# Deploy and Host FileGator on Railway

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/deploy/filegator-file-manager?referralCode=sLjDXb&utm_medium=integration&utm_source=button&utm_campaign=filegator-file-manager)

[FileGator](https://github.com/filegator/filegator) is a multi-user file manager for uploading, organizing and sharing files from a web browser. Give each account a home folder and choose who can read, write or download its contents.

## About Hosting FileGator

Open the FileGator domain. Sign in as `admin` with `ADMIN_PASSWORD` from the service variables. The wrapper replaces the upstream sample password before serving the first request. Set your own password in FileGator and store it safely. Changing the variable does not reset an existing account.

Create a separate account for each collaborator. Leave the guest account without permissions for private storage. Anyone with a public share link may be able to read its contents.

## Common Use Cases

- Collect deliverables in separate client folders
- Share a folder with read-only accounts
- Manage a small team archive

## Dependencies for FileGator Hosting

FileGator v8.1.7 (MIT) runs in one service with one persistent volume. No separate database is required.

### Deployment Dependencies

- [Upstream source and documentation](https://github.com/filegator/filegator)
- [Railway volume backups](https://docs.railway.com/volumes/backups)

### Implementation Details

The service listens on port 8080 as UID 65532. The volume mounted at `/data` holds both `private` (users, settings and session key) and `repository` (files). Back up the entire volume. Keep one replica and check free space before large uploads. Storage and outbound transfers are billed separately.

If the setup notice appears, correct the indicated variable or restore the volume and redeploy. Keep `ADMIN_PASSWORD` between 16 and 72 bytes.

## Why Deploy FileGator on Railway?

Railway provides HTTPS and persistent storage for the file manager. Redeploying the app leaves accounts and files on the same volume.

This is an independent community template. The wrapper is MIT licensed. The upstream software retains its own licence.
