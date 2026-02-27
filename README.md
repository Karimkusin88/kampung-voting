# 🌴 Kampung-Voting: ZK CLI Tool

A command-line interface (CLI) tool for privacy-preserving grassroots voting, built with Node.js and [Noir](https://noir-lang.org/) (Aztec Network).

## 📖 Overview
In local communities, voting transparency is important, but voter privacy is paramount to prevent intimidation. This Monorepo contains a Zero-Knowledge circuit that validates a user's vote and generates a Nullifier to prevent double-voting, without exposing the voter's identity or specific choice.

## 🏗️ Architecture
- `/circuit`: The Noir smart contract (ZK backend) using Pedersen hashing for nullifiers.
- `/cli`: The Node.js wrapper to interact with the circuit via terminal.

## 🚀 Quick Start
```bash
# Navigate to the CLI directory
cd cli

# Cast a confidential vote (Usage: node index.js vote <PIN> <CHOICE> <PROPOSAL_ID>)
node index.js vote 999 1 10
