# Kali MCP - AI-Driven Security Testing Platform

A proof-of-concept (PoC) that demonstrates integrating Kali Linux security tools with opencode through the Model Context Protocol (MCP). This project enables AI-assisted security testing and penetration testing workflows by exposing comprehensive Kali tooling through an intelligent MCP bridge.

## Overview

**Kali MCP** bridges the gap between AI assistants and professional security testing tools. It provides a secure, containerized environment where opencode can orchestrate complex security assessments using industry-standard Kali Linux tools.

### Use Cases

- Automated vulnerability scanning and assessment
- Penetration testing orchestration via AI
- Security research and tool experimentation
- Educational demonstrations of security testing workflows
- Integration testing of security tools

## Prerequisites

### Software Requirements

- [docker](https://docs.docker.com/engine/install/)
- [opencode](https://opencode.ai/)
- Git

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/yourusername/kali-mcp.git
cd kali-mcp
```

### 2. Build the Docker Image

```bash
docker-compose build
```

This will:
- Pull the latest Kali Linux rolling image
- Install 16+ security tool suites
- Install MCP-Kali-Server and dependencies
- Configure the Flask API server

### 3. Start the Container

```bash
docker-compose up -d
```

Verify the container is running:

```bash
docker-compose ps
```

Expected output:
```
NAME                COMMAND             STATUS              PORTS
kali-mcp            /entrypoint.sh      Up 2 seconds        127.0.0.1:5000->5000/tcp
```

### 4. Configure opencode

Update your OpenCode configuration to use the Kali MCP server:

```json
{
  "mcpServers": {
    "kali": {
      "command": "docker",
      "args": ["exec", "-i", "kali-mcp", "python", "-m", "mcp.server"]
    }
  }
}
```

### 5. Run Your First Security Test

In opencode, you can now request security tests:

```
"Scan the target 192.168.1.1 with nmap to identify open ports"
```

The AI will:
1. Parse your request
2. Call the appropriate Kali tool via MCP
3. Execute the scan in the container
4. Return results to you

## Usage Examples

### Example 1: Network Reconnaissance

```
User: "Scan 192.168.1.100 for open ports and services"

opencode will:
1. Call nmap with appropriate flags
2. Execute: nmap -sV 192.168.1.100
3. Return results showing open ports and services
```

### Example 2: Web Application Testing

```
User: "Check http://example.com for common vulnerabilities"

opencode will:
1. Run Nikto for web server vulnerabilities
2. Run SQLmap for SQL injection vulnerabilities
3. Compile results into a vulnerability report
```

### Example 3: Credential Testing

```
User: "Test SSH access to 192.168.1.50 with common credentials"

opencode will:
1. Call Hydra with SSH service
2. Use common username/password combinations
3. Report successful credentials (if any)
```

### Example 4: WordPress Security Assessment

```
User: "Scan the WordPress site at blog.example.com"

opencode will:
1. Execute WPScan
2. Identify WordPress version, plugins, themes
3. Report known vulnerabilities
4. Suggest remediation steps
```

### Example 5: File-Based Operations

```
User: "Crack the password hashes in /share/hashes.txt"

opencode will:
1. Access hashes from the shared volume
2. Execute John the Ripper
3. Save results to /share/cracked_hashes.txt
4. Report findings
```

## Operational Security

⚠️ **Important Warnings**:

1. **Legal Compliance**: Only test systems you own or have explicit permission to test
2. **Responsible Disclosure**: Follow responsible disclosure practices for vulnerabilities found
3. **Data Protection**: Ensure test results don't expose sensitive information
4. **Access Control**: Restrict access to the host running this container
5. **Audit Logging**: Consider implementing logging for all security tests performed

## License

This project is provided as-is for educational and authorized security testing purposes.

**Important**: Users are responsible for ensuring they have proper authorization before conducting any security tests. Unauthorized access to computer systems is illegal.

## Credits

- **MCP-Kali-Server**: https://github.com/Wh0am123/MCP-Kali-Server