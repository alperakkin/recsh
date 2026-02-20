# recsh

**recsh** records your terminal session and converts it into a reusable
shell script.

It is useful when you want to:

-   Turn manual terminal work into an install/setup script
-   Document steps you performed
-   Automate repetitive setups
-   Share reproducible environments

------------------------------------------------------------------------

## Features

-   Runs a real shell session
-   Captures commands as you type them
-   Generates a runnable script
-   Removes duplicate commands
-   Marks interactive commands as comments
-   Works with Bash and Zsh
-   macOS and Linux compatible

------------------------------------------------------------------------

## Installation

### Requirements

-   Go 1.20+

Clone the repository:

    git clone https://github.com/yourname/recsh.git
    cd recsh

Build:

    make build

Binary will be created in:

    build/recsh

Optional global install:

    make install

Then you can run:

    recsh

------------------------------------------------------------------------

## Usage

Start recording a session:

    recsh -o setup.sh

Run the commands you want to record.

Example session:

    mkdir project
    cd project
    go mod init example
    go get github.com/gin-gonic/gin
    vim main.go
    exit

When you type `exit`, recsh generates the script.

------------------------------------------------------------------------

## Example Output

    #!/usr/bin/env bash
    set -e
    set -o pipefail

    mkdir project
    cd project
    go mod init example
    go get github.com/gin-gonic/gin
    # interactive: vim main.go

The generated file is executable.

------------------------------------------------------------------------

## Makefile Commands

Build:

    make build

Run:

    make run

Clean:

    make clean

Install globally:

    make install

------------------------------------------------------------------------

## Typical Use Cases

### Project Setup Script

    recsh -o install.sh

Perform all setup steps once, then reuse:

    ./install.sh

------------------------------------------------------------------------

### Environment Documentation

Instead of manually writing steps in a README, just record them.

------------------------------------------------------------------------

## How It Works

recsh launches a **PTY (pseudo terminal)** and records commands before
sending them to your shell.

Flow:

    User Input
       ↓
    recsh captures
       ↓
    command sent to shell
       ↓
    session ends
       ↓
    script generated

Shell history is not used, making it reliable across shell
configurations.

------------------------------------------------------------------------

## Supported Shells

-   bash
-   zsh

recsh automatically detects your default shell.

------------------------------------------------------------------------

## Limitations

Currently not fully supported:

Multiline commands such as:

    echo hello \
    world

Alias expansion.

------------------------------------------------------------------------

## Roadmap

Planned improvements:

-   Multiline command support
-   Smarter script cleanup
-   Session replay
-   Markdown export
-   CI/CD integration

------------------------------------------------------------------------

## Contributing

Pull requests and ideas are welcome.

------------------------------------------------------------------------

## License

MIT

Generated on 2026-02-20T11:12:29.673654
