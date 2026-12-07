# Diamond IPTV website

Static multilingual website for Diamond IPTV. Run `npm run build` with Node.js to generate the `dist/` folder. Contact details are configured in `site.config.js`.

For GitHub, unzip the source archive and upload its contents, retaining the folder structure. The generated `dist/` folder is intentionally excluded; the build creates it.

For Coolify, connect the repository and choose Dockerfile as the build method. The image builds the static site and serves it on port 80. Configure your domain and HTTPS in Coolify.

