
BASE_URL=https://saas14.dev.portnumber53.com npm run test:e2e

## Open dependency follow-up for GHSA-5pm8-86m8-9m6r

The direct development dependency uses `basic-ftp@6.2.4`. Puppeteer's browser download tooling still installs `basic-ftp@5.3.1` through `@puppeteer/browsers → proxy-agent → pac-proxy-agent → get-uri@6.0.5`. The locked `get-uri` requires `basic-ftp@^5.0.2`.

This path is reachable during browser downloads if the proxy configuration selects an FTP-hosted proxy auto-configuration file (`pac+ftp`). When FTP modification-time lookup is unavailable, `get-uri` lists the directory. An affected MLSD listing can make that lookup fail. The frontend application and Worker do not import this tooling. Avoid FTP-hosted proxy configuration for browser downloads while this path remains.

Keep this follow-up open until a compatible parent update removes the affected copy. Verify with `npm ls basic-ftp` from `frontend` after updating the lockfile.
