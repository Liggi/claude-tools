# Liggi's Claude Code Tools

A collection of useful hooks and tools for Claude Code.

## Tools Included

### Comment Analyzer Hook

Automatically analyzes code comments in real-time to identify redundant ones that don't add value. Helps keep your codebase clean by flagging comments that merely restate what the code does rather than explaining why or providing useful context.

**Features:**
- Detects redundant comments that state the obvious
- Identifies transitional comments referencing old code states
- Uses GPT-5-mini for intelligent analysis
- Blocks edit operations when redundant comments are found
- Provides clear feedback on why each comment is flagged

## Installation

### Quick Install

```bash
curl -sSL https://raw.githubusercontent.com/jasonliggi/claude-tools/main/install.sh | bash
```

### Manual Install

1. Clone this repository:
   ```bash
   git clone https://github.com/jasonliggi/claude-tools.git
   cd claude-tools
   ```

2. Run the install script:
   ```bash
   ./install.sh
   ```

3. Add the hook configuration to your Claude Code settings.json (the install script will show you exactly what to add).

## Requirements

- Claude Code installed and configured
- `gpt5-mini` command available in your environment
- Python 3.x

## Configuration

The comment analyzer hook is configured to run on `Edit`, `MultiEdit`, and `Write` operations. You can customize this by modifying the `matcher` pattern in your settings.json.

## Contributing

This is a personal collection of tools I've built for my own use. Feel free to fork and adapt for your needs!

## License

MIT