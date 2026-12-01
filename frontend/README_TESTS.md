
BASE_URL=https://saas14.dev.portnumber53.com npm run test:e2e

## Browser tooling dependencies

Puppeteer 25 uses `@puppeteer/browsers` 3. The frontend lockfile no longer installs `extract-zip` or the previous browser downloader’s `get-uri → basic-ftp@5.3.1` dependency. This resolves the browser-tooling follow-up for GHSA-5pm8-86m8-9m6r. Run `npm ls basic-ftp` in `frontend` to verify that only the direct development dependency remains.
