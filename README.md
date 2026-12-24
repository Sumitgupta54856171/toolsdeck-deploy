# toolsdeck-deploy

Deploy the ToolsDeck image from GitHub Container Registry using Docker Compose.

```sh
cp .env.example .env
bash compose-deploy.sh
```

Edit `.env` to match your server before starting. For a private GHCR package, sign in to `ghcr.io` on the deployment server with a token that has package read access.

Run `bash cloudflared.sh` to generate the Cloudflare configuration and display the command to start the tunnel with your private token.
