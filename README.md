<<<<<<< HEAD
# WedWish — Digital Wedding Invitation Management System

A PHP + MySQL mini-project for XAMPP. It includes customer/admin authentication, invitation creation and editing, ten starter templates, event schedules, image uploads, public invitations, QR image links, guest lists and RSVP tracking.

## Requirements
- XAMPP with PHP 8.0+ and MySQL/MariaDB
- Apache and MySQL running
- Browser with internet access for Bootstrap, Google Fonts and QR image API

## Install on XAMPP
1. Extract the `wedwish` folder into `C:\xampp\htdocs\wedwish`.
2. Open `http://localhost/phpmyadmin`.
3. Import `database/wedwish.sql` (or create database `wedwish` and import the file).
4. Check `config/config.php`. Default XAMPP settings are `localhost`, database `wedwish`, user `root`, blank password.
5. Ensure `uploads/` is writable by Apache. Keep PHP execution disabled in that folder (the included `.htaccess` does this on Apache).
6. Visit `http://localhost/wedwish/`.

## Demo admin
- Email: `admin@wedwish.local`
- Password: `password`

The demo password is intentionally simple for local demonstration only. Change it before exposing the project to a network. To create a customer account, use **Get started**.

## Main routes
- `/` — public homepage
- `register.php`, `login.php` — authentication
- `dashboard.php` — customer dashboard
- `create-invitation.php`, `edit-invitation.php` — invitation builder
- `invitation.php?id=1` — public invitation (published invitations only)
- `guest-management.php` — guest list
- `rsvp-responses.php` — RSVP report
- `upload-gallery.php?id=1` — additional photo gallery
- `admin/` — admin dashboard and management

## Notes / implementation choices
- Passwords use `password_hash()` / `password_verify()`.
- Database calls use PDO prepared statements.
- Important POST forms use session CSRF tokens.
- Uploaded files are restricted to JPG, PNG and WEBP, checked by MIME and image inspection, renamed randomly and capped at 5 MB.
- Customer invitation edits and guest/RSVP reports are ownership-scoped.
- QR code images are rendered through `api.qrserver.com`. For offline deployment, replace this with a locally installed QR library such as `endroid/qr-code`.
- Forgot-password is a demonstration interface only. A real deployment needs a verified email provider, one-time reset tokens, expiry and rate limiting.
- Public invitation page currently accepts one RSVP per invitation + phone number. This prevents the same phone from submitting multiple responses.
- Set a strong admin password and configure HTTPS, secure session cookies, rate limits, upload storage outside the web root, and backups before production use.

## Demo workflow
1. Register a customer.
2. Create an invitation, select a template and publish it.
3. Open **My invitations**, then open the public link or scan/download the QR image.
4. Add guests from Guest Management.
5. Submit an RSVP from the public page and view it in RSVP Responses.
6. Use the gallery link `upload-gallery.php?id=YOUR_INVITATION_ID` to add more couple/family photos.
7. Log in as the demo admin to manage users, invitations and templates.

## Scope notes
This is a locally runnable educational starter, not a production SaaS release. The invitation design catalogue uses reusable CSS previews rather than ten separately art-directed graphic files. Music playback and automated invitation delivery are not included; the project does not ship copyrighted music or a mail/SMS gateway.
=======
# Wedwish
>>>>>>> 558c154299790938e698abb4738d271bc382e742
