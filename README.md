<!--
SPDX-FileCopyrightText: 2026 tfoerst3r <32761865+tfoerst3r@users.noreply.github.com>

SPDX-License-Identifier: CC-BY-4.0
-->

<div align='center'>
  <h1>Forwarding Script</h1>
</div>

Forwarding Script for code project generations in `./code/`.

## Getting Started

### Prerequisites

> Which software does the user need to have installed to run your project?
> Which knowledge should they possess? (Link to potential learning resources)
> Does the user require any accounts/ access rights with third-party services?

### Installation

Put it in a folder which is in your PATH. 


## Usage

The current script is a sub-script in order to generate code projects:

``` bash
$ project code [OPTIONS] ARG
```

Currently only argument available is `python`. This script only forwards to another script in the folder declared in the variable `SCRIPT_FOLDER`.

Current setup:
```
$HOME/bin/
├── ...
├── project
├── projects
│   ├── generate_code
│   ├── ...
│   └── projects_code
│       └── generate_code_python
...
```


## Contributing

We are accepting merge requests, bug reports, and feature requests.

## License

See `LICENSE.md` for more information.

