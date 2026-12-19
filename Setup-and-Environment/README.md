# Setup and Environment

## 1. Overview

This section covers the initial setup required to start working with TLA+. It includes installing Java, setting up a development environment, and getting familiar with the basic files used in a TLA+ project.

## 2. Prerequisites and Installation

Before getting started, a few things need to be installed.

### 2.1 JDK (Java Development Kit)

TLA+ tools use Java to run, so we need to have a JDK installed on our system.

After installing it, open a terminal and check whether Java is working:

```bash
java -version
```

If the installed Java version appears, the setup is ready.

### 2.2 TLA+ Development Environment

There are different ways to work with TLA+. For this setup, we will use Visual Studio Code.

#### Option A: VS Code

1. Download and install [Visual Studio Code](https://code.visualstudio.com/).
2. Open the Extensions Marketplace.
3. Search for the TLA+ extension and install it.
4. Configure the extension to use the TLA+ tools.
5. Create a new `.tla` file to get started.

Another option is to use the [TLA+ Toolbox](https://lamport.azurewebsites.net/tla/toolbox.html), which provides a separate environment for writing and checking TLA+ specifications.

## 3. Basic TLA+ Project Files

While working with TLA+, we will come across a few different file types. Here is what each of them does.

### `.tla` — Specification File

This is where we write our TLA+ code. It describes how a system works, what its current state looks like, and how that state can change.

For example, `Counter.tla` can describe a simple counter that starts at zero and increases by one.

### `.cfg` — Configuration File

The `.cfg` file is used by TLC (the TLA+ model checker). It tells TLC what to check when running a specification.

For example, it can define constants, invariants, and other properties that we want to verify.

A common naming convention is to keep the configuration file named after its specification, such as `Counter.cfg`.

### `.out` — Output Directory

When TLC runs, it can generate an output directory containing information about the model-checking process.

For example, `Counter.out` may contain generated metadata and information about the states explored during the run.

It is generated automatically and does not need to be written manually.

### Other Files

| Extension | Purpose |
|---|---|
| `.jar` | Contains Java tools and libraries, such as the TLA+ tools. |
| `.class` | Compiled Java class files. |
| `.log` | Contains execution or debugging logs, when generated. |
| `.md` | Used for project documentation and notes. |

## 4. Running a Specification

Once everything is installed, we can create our first specification and check it using TLC.

The basic process is:

1. Write the specification in a `.tla` file.
2. Create a `.cfg` file for the model checker.
3. Open the specification in VS Code.
4. Run TLC.
5. Check the results and see whether any errors or property violations are reported.

For now, we will start with small examples and gradually move towards more complex specifications.

## 5. References

- [TLA+ Official Website](https://lamport.azurewebsites.net/tla/tla.html)
- [TLA+ Tools](https://github.com/tlaplus/tlaplus)
- [TLA+ Examples](https://github.com/tlaplus/Examples)
- [TLA+ VS Code Extension](https://marketplace.visualstudio.com/search?term=TLA%2B&target=VSCode)