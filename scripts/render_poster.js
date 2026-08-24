const { chromium } = require('playwright-core');
const path = require('path');
const { pathToFileURL } = require('url');

const EDGE = 'C:\\Program Files (x86)\\Microsoft\\Edge\\Application\\msedge.exe';

async function shot(htmlFile, pngFile, width, height) {
  const htmlUrl = pathToFileURL(htmlFile).href;
  const browser = await chromium.launch({
    executablePath: EDGE,
    headless: true,
    args: ['--force-device-scale-factor=1', '--hide-scrollbars'],
  });
  const context = await browser.newContext({
    viewport: { width, height },
    deviceScaleFactor: 1,
  });
  const page = await context.newPage();
  await page.goto(htmlUrl, { waitUntil: 'load', timeout: 60000 });
  await page.evaluate(async () => {
    await document.fonts.ready;
    const imgs = Array.from(document.images);
    await Promise.all(imgs.map((i) => (i.decode ? i.decode().catch(() => {}) : Promise.resolve())));
  });
  await page.waitForTimeout(600);
  await page.screenshot({ path: pngFile, fullPage: false });
  await browser.close();
  console.log('RENDERED', pngFile, width + 'x' + height);
}

const html = process.argv[2];
const png = process.argv[3];
const width = Number(process.argv[4] || 1773);
const height = Number(process.argv[5] || 2364);
shot(path.resolve(html), path.resolve(png), width, height).catch((e) => {
  console.error('ERR', e);
  process.exit(1);
});
