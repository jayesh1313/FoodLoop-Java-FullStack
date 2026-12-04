# Food Loop — Full-Stack Java Food Donation Platform

Food Loop is a multi-page food recovery and donation-management platform connecting donors, food vendors, NGOs, volunteers, couriers and administrators.

**Stack:** Java 21, Spring Boot 3.5, PostgreSQL, Flyway, Spring Security, HTML, CSS, JavaScript, Maven.

## Features
Role-based registration and login, account approval, food donations, donation review, NGO requests, campaigns, delivery assignment and tracking, NGO receipt confirmation, notifications, feedback, support tickets, audit history and reports.

**31 HTML pages and PostgreSQL schema migrations** are included in the full application source.

## Project status
The full source is being prepared for import. Build, database integration, CSRF flows, authorization and production security require verification before public launch.

## Upload full project
Download the GitHub-ready package and run `PUSH-TO-GITHUB.ps1` from its extracted folder. This copies the complete project into this repository using Git for Windows, excluding real secrets.

## Deployment
See `DEPLOY-ON-RENDER.md` and `Dockerfile`. Java and PostgreSQL cannot run on GitHub Pages: use a hosted Java web service and managed PostgreSQL database.

## Security
**Never commit a real `.env` file, login credentials, personal data, or PostgreSQL backups.** Only `.env.example` placeholders belong in the repository.
