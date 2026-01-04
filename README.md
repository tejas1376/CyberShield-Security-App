# CyberShield Security App

## Screenshots

<div align ="center">
  <img src="screenshots/screenshot_1.png" width="250" />
  <img src="screenshots/screenshot_2.png" width="250" />
  <img src="screenshots/screenshot_3.png" width="250" />
  <img src="screenshots/screenshot_4.png" width="250" />
  <img src="screenshots/Screenshot_5.png" width="250" />
</div>

A professional Flutter security application that monitors device health and stores sensitive data in an encrypted, PIN-locked vault. Built with a sleek cyber/dark theme aesthetic.

## Features

## Dashboard (Monitor)
Hardware Audit: Display device model, OS version, and security status

Network Intel: Fetch and display public IP address via API

Security Feed: Scrollable list of security tips and best practices

Real-time Monitoring: Continuous device health assessment

## Gatekeeper (Protect)
PIN Authentication: Secure 4-digit PIN protection for vault access

Auto-lock Timer: Automatic vault locking after configurable time

Failed Attempt Protection: 3-strike lockout system

Encrypted Storage: All data encrypted using Hive with AES encryption

## Encrypted Vault (Store)
Secure Storage: Local encrypted storage using Hive

CRUD Operations: Add, view, edit, and delete passwords/notes

Categories & Search: Organize items with categories and search functionality

Password Visibility Toggle: Secure show/hide password with warnings

Data Encryption: AES-256 encryption for all sensitive data

## Tech Stack
Core Framework
Flutter 3.10+ - Cross-platform framework

Dart 3.0+ - Programming language

State Management
Provider 6.x - Simple yet powerful state management

## Storage & Security
Hive 2.x - Lightweight NoSQL database

Hive Encryption - Built-in AES encryption

Flutter Secure Storage - Secure key storage

## UI & Design
Material Design 3 - Modern UI components

Custom Cyber Theme - Dark theme with neon accents

Responsive Layout - Works on all screen sizes

## Networking & APIs
HTTP - For IP address fetching

Device Info Plus - Hardware information

Package Info Plus - App version information

## Installation
Prerequisites
Flutter SDK 3.10 or higher

Android Studio / VS Code

Android SDK / Xcode (for mobile builds)

## Security Features
Data Protection
Local Encryption: All vault data encrypted with AES-256

Secure Key Storage: Encryption keys stored in secure storage

PIN Protection: 4-digit PIN required for vault access

No Cloud Storage: All data stays on-device

## Security Measures
Failed Attempt Lockout: 3 wrong attempts trigger 1-minute lockout

Auto-lock: Vault automatically locks after inactivity

Password Masking: Passwords hidden by default with toggle

Security Warnings: Warnings when sensitive data is visible

## API Integration
IP Address API
Endpoint: https://api.ipify.org?format=json

Purpose: Fetch public IP address for network monitoring

Fallback: Graceful error handling if API is unavailable

## UI/UX Features
Cyber Theme
Dark Background: #0A0A0F (Almost black)

Card Background: #1A1A2E (Dark navy)

Accent Colors: Neon blue, purple, and green

Monospace Fonts: Cyber-style typography

Glowing Effects: Neon shadows and gradients

## Interactive Elements
Smooth Animations: Loading states and transitions

Haptic Feedback: Tactile responses on interactions

Refresh Indicators: Pull-to-refresh functionality

Search & Filter: Real-time search with categories

## Future Enhancements
Planned Features
Biometric Authentication: Fingerprint/Face ID support

Cloud Backup: Encrypted cloud synchronization

Password Generator: Strong password generation

Security Audit: Password strength analysis

Dark Web Monitoring: Breach detection

Multi-language Support: Internationalization

## Security Improvements
Two-Factor Authentication: Additional security layer

Time-based Lockouts: Increasing lockout durations

Encrypted Exports: Secure data backup/transfer

Security Logs: Access history tracking