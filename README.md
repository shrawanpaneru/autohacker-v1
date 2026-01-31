# Kali MCP & Molt Bot

A powerful, unrestricted AI agent framework designed to control Kali Linux via Docker and interact through WhatsApp. This project leverages the Model Context Protocol (MCP) to bridge local LLMs (like LM Studio) with system administration and cybersecurity tools.

## 🚀 Architecture

- **Molt Bot (OpenClaw)**: The central gateway that manages the WhatsApp integration and AI agent logic.
- **Kali MCP Server**: A specialized server running inside a Docker container that provides access to Kali Linux tools (nmap, hydra, etc.).
- **Windows Host MCP**: A local Python server that allows the agent to execute PowerShell/CMD commands on the host machine.
- **LM Studio**: The local LLM backend powering the agent with unrestricted models (Llama 3.1 Abliterated).

## 🛠️ Prerequisites

- **[Docker Desktop](https://www.docker.com/products/docker-desktop/)**: To run the Kali tools container.
- **[LM Studio](https://lmstudio.ai/)**: To host your local LLM (OpenAI-compatible API).
- **[Node.js](https://nodejs.org/)**: Required for OpenClaw.
- **Python 3.10+**: To run the MCP servers and agents.

## 📦 Setup

### 1. Build the Kali Container
Navigate to the project root and build the Docker image:
```bash
docker build -t kali-mcp .
```

### 2. Configure LM Studio
- Search for `Llama-3.1-8B-Instruct-Abliterated`.
- Download a Quantized version (Q4_K_M or Q5_K_M).
- **IMPORTANT**: Set the Context Length to `16384` in Hardware Settings.
- Start the Local Server on port `1234`.

### 3. OpenClaw / Molt Bot Configuration
- Copy `moltbot.json.example` to `C:\Users\<YourUser>\.openclaw\moltbot.json`.
- Update the paths in `cliBackends` to point to your `host_server.py`.
- Set your `auth.token` for the gateway.

### 4. Running the Bot
Use the provided batch file:
```bash
run_molt_bot.bat
```
Scan the QR code on your terminal with WhatsApp to link the bot.

## 🛡️ Usage

Once connected, you can send commands via WhatsApp. 
**Examples:**
- *"Scan localhost for open ports."*
- *"Check if there are any suspicious processes on the Windows host."*
- *"Run a fast scan on 192.168.1.1."*

## ⚠️ Security Warning

**This project provides unrestricted access to your computer.** Use it only in controlled, legal environments. Do not expose the gateway to the public internet without proper authentication and security measures.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
