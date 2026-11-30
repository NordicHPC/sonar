# Sonar change log

Older sections are at best partial.  Newer sections (since 0.15) aim to be comprehensive.  In
general, all relevant fixes are uplifted from release branches to main, so a change for v0.16 (say)
will always be on main and in all later releases.

Since v0.13.0, the output format is documented by the file [NEW-FORMAT.md](NEW-FORMAT.md) which is
auto-generated from a Go data structure that specifies the JSON output format.  Changes to the
output format can most easily be be seen by diffing this file against a desired tag, starting with
"v0.13.0".  Such changes are therefore no longer mentioned specially below.

## Changes in v0.19.0 (on `main`)

* Bug 600 - abort on panic in release builds
* Bug 592, 589, 362 - **IMPORTANT FUNCTIONALITY.** Give sonar access to privileged data by running as
  client under a privileged server.
* Bug 587 - Harden NVIDIA process probing
* Bug 581 - Improvements to API doc
* Bug 566 - Document time series better
* Bug 562 - Update to Rust 2024 Edition.
* Bug 559 - Allow the Kafka proxy to perform authorization, removing the need for configuring
  Kafka with that information.
* Bug 556 - **IMPORTANT FUNCTIONALITY.** The Kafka proxy can also do HTTPS, it does not need to be
  behind a web server.  This allows it to easily use self-signed certificates.
* Bug 551 - Relicense from GPL3 to MIT.
* Bug 549 - **IMPORTANT FUNCTIONALITY.** If ca-file is added to the sonar config for HTTP POST or the
  Kafka REST API then it will be used to check / encrypt an HTTPS channel.  This allows it to easily use
  self-signed certificates.
* Bug 540 - **IMPORTANT FUNCTIONALITY.** Added the ability to exfiltrate data by HTTP POST to a REST API
  endpoint (subject to some further tweaks).
* Bug 534 - Add a data anonymization utility to enable the easy generation of test data from real data
* Bug 516 - **IMPORTANT FUNCTIONALITY.** Introduce `global.hostname-only` as a better way of managing
  how node names are reported, default true (differs from v0.18)
* Bug 459 - **REMOVED FUNCTIONALITY.** Remove the half-implemented (and poorly-implemented) `cluster.domain`
  setting.
* Add Security bug reporting.
* Track licenses of dependencies.
* Generate Go API spec from format spec.
* Sundry bug fixes and tweaks.

## Changes in v0.18.4 (on `release_0_18`)

* Bug 535 - Log warnings and errors to the syslog
* Bug 536 - Implement a setting to limit the amount of data transmitted at one time

## Changes in v0.18.2 (on `release_0_18`)

* Bug 527 - **IMPORTANT FIX.** Parse non-integral volumes coming from Slurm, notably average disk
  traffic volumes.

## Changes in v0.18.1 (on `release_0_18`)

* Bug 516 - **IMPORTANT FUNCTIONALITY.** Introduce `global.hostname-only` as a better way of managing
  how node names are reported, default false.

## Changes in v0.18.0 (on `release_0_18`)

* Bug 474 - Add a REST proxy to be used with Kafka when the nodes are behind HTTP proxies.
* Bug 483 - Synthesize a PID for rolled-up processes.
* Bug 493 - Assets for building RPMs and other build artifacts
* Bug 502 - User manual, design doc, developer doc, and general doc cleanup
* Bug 503 - Use newer power API on AMD GPUs
* Bug 505 - Log errors to the journal, not to stderr
* No bug - introduced `sonar sample` as the canonical way to say `sonar ps` (older)
* No bug - introduced `sonar jobs` as the canonical way to say `sonar slurm` (older)
* Misc tweaks and cleanup as usual

## Changes in v0.17.0 (on `release_0_17`)

* Bug 244 - **REMOVED FUNCTIONALITY.** Remove all code related to producing CSV and the "old" JSON
  format, asking for those formats will now cause errors.  The --json switch is still accepted but
  has no effect.
* Bug 434 - **IMPORTANT FUNCTIONALITY.** Introduce the batch-size setting to allow very large
  slurm job lists to be split into multiple messages.
* Bug 443 - Added `[programs]` section and moved the topo command strings there, though they are still
  recognized in their old location in `[sysinfo]`.  The new section has entries for all the slurm
  programs too.
* Bug 445 - Capture disk statistics.
* Bug 453 - Use standard logging, allow control via RUST_LOG.
* Bug 457 - Grab processes running inside Docker containers.
* Bug 459 - Allow for a 'domain' suffix in `[cluster]` data for some broken clusters.
* Bug 464 - Handle Tera and Peta suffixes.
* Bug 468 - Send cluster messages on startup.
* Bug 471 - Parse the nodelist in slurm data better.
* Misc testing and infra improvements.

## Changes in v0.16.1 (on `release_0_16`)

* Bug 450 - compute distances correctly to avoid erroring out when NUMA nodes are fewer than sockets;
  expose `numa_nodes` field on sysinfo for good measure.

## Changes in v0.16.0 (on `release_0_16`)

* Bug 335 / Bug 415 - **BREAKING CHANGE.** The `cpu_util` field was not emitted properly, it should
  have been scaled by 100 according to docs (it's a percentage) and the time window should be
  determined accurately.  Older data will look weird compared to new data
* Bug 352 - **MAJOR FUNCTIONALITY.**  Populate the `topo_svg` field, introduce a `topo_text` field,
  and expand the config file so as to be able to specify how to generate those data
* Bug 353 - Remove the `software` field.
* Bug 387 - **IMPORTANT FIX.** Parse some slurm data, notably ReqMem, correctly.  Previously the
  parser would always return 0 for this field
* Bug 401 - better error messages for Kafka
* Bug 402 - synthesize a UUID on AMD cards when needed
* Bug 402 - change the syntax of synthesized UUIDs on XPU (now joint with AMD)
* Bug 403 - allow cards from multiple manufacturers on the same node
* Bug 407 - clarify semantics of the GPU index field in several data types
* Bug 408 - **UX CHANGE.** The output format now defaults to "new JSON", and the cluster name
  is no longer a required argument for that (defaulting to the empty string).
* Bug 410 - output on stderr does not by itself cause a subcommand to fail, so long as the
  exit code is 0
* Bug 409 / 437 - **MAJOR FUNCTIONALITY.** Run scontrol in addition to sacct in order to extract
  resource request for pending jobs.  Remove the unused `gres_detail` field of slurm job data and
  introduce two fields `allocated_resources` and `requested_resources` and fill them with unparsed
  resouce data from sacct and scontrol.
* Testing (sundry): Many testing improvements
* Doc (sundry): Various improvements


## Changes in v0.15.0 (on `release_0_15`)

* Feature (Rust/C): Support for XPU and Habana GPUs
* Cleanup (Rust): Signal handling improvements
* Cleanup (Rust): Rewrite daemon and Kafka message pumps
* Testing (sundry): Many testing improvements
* Rust: Dependency updates
* Rust: Minimum Rust version is now 1.77


## Changes in v0.14.x-devel (on `release_0_14`)

**New output sink**: A 'directory' output sink for the daemon mode.  (v0.14.0)

**Cleanup**: Documentation.  Code reorg and cleanup, abstracting out Linux support.  (v0.14.0)


## Changes in v0.13.x (on `release_0_13`)

**Bug fixes**.  Sundry daemon bug fixes (v0.13.1 and v0.13.2)

**Kafka exfiltration**.  Data can be sent via the Kafka protocol (with SSL encryption and SASL
authentication) to a network broker, rather than relying on an external agents for communication.
(v0.13.0)

**Daemon mode**.  In this mode, Sonar will stay memory-resident and perform sampling and information
gathering according to a configuration file, normally exfiltrating the data over a network channel
using built-in exfiltration.  This aims to reduce the overhead of running Sonar.  (v0.13.0)

**New JSON format**.  The new format is obtained using `--json` for all command and is a clean
format described in prose in [doc/NEW-FORMAT.md](NEW-FORMAT.md) and in executable form in
[util/formats/newfmt/types.go](../util/formats/newfmt/types.go).  (v0.13.0)

**`sonar cluster` command introduced**.  For clusters under Slurm control, this will produce data about
the cluster configuration (partitions, nodes).  (v0.13.0)

**Many new data fields in the new data format**.  Too many to summarize here.  (v0.13.0)

**All commands can emit JSON or CSV under a command-line switch**.  The defaults remain the same for now:
CSV for `ps` and `slurm`, JSON for `sysinfo`.  (v0.13.0)

**Per-GPU load data introduced**.  Added the `gpuinfo` field which is printed with one of the records
per `sonar ps` invocation. (v0.13.0)

**`sonar slurm` command introduced**.  This extracts information from the Slurm database about
completed jobs within a time window, on CSV format.  (v0.13.0)

**Use SMI libraries**.  Sonar will no longer run `nvidia-smi` and `rocm-smi` to obtain GPU data but
will dynamically load the cards' SMI libraries and obtain data via them.  (v0.13.0)


## Changes in v0.12.x (on `release_0_12`)

**System load data introduced**.  Added the `load` field which is printed with one of the records
per `sonar ps` invocation. (v0.12.0)


## Changes in v0.11.x

**Better `ps` data**.  More data points. (v0.11.0)


## Changes in v0.10.x

**Less output**.  Removed the `cores` and `memtotalkib` fields, as they are supplied by `sonar
sysinfo`. (v0.10.0)

**Batchless job ID**.  The meaning of the `job` field for systems without a batch queue (`sonar ps
--batchless`) has changed from being the pid of the process below the session leader to being the
more conventional process group id.  In most situations this won't make a difference. (v0.10.1)


## Changes in v0.9.x

**Sysinfo introduced**.  The `sonar sysinfo` subcommand was introduced to extract information about
the system itself.

**More help when information is missing**.  The user name field now includes the UID if the user
name can't be obtained from system databases but the UID is known. (v0.9.0)


## Changes in v0.8.x

**Better `ps` data**.  More clarifications, more data points. (v0.8.0)

**Less use of external programs**.  We go directly to `/proc` for data, and no longer run `ps`.

**Less `ps` output**. Fields that hold default values are not printed. (v0.8.0)


## Changes in v0.7.x

**Improved `ps` process filtering.** The filters used in previous versions (minimum CPU
`--min-cpu-percent`, and memory usage `--min-mem-percent`) are nonmonotonic in that records for a
long-running job can come and go in the log over time.  Those filters are still available but
monotonic filters (for non-system jobs `--exclude-system-jobs`, and for jobs that have been running
long enough `--min-cpu-time`) are now available and will result in more easily understood data.

**Improved `ps` process merging.** Earlier, sonar would merge some processes unconditionally and
somewhat opaquely.  All merging is now controlled by command-line switches and is more transparent.

**Better `ps` data.** Additional data points are gathered, notably for GPUs, and the meaning of the data
being gathered has been clarified.

**Self-documenting `ps` data.** The output format has changed to use named fields, which allows the introduction
of fields and the use of default values.

**Clearer division of labor with a front-end tool.** Front-end tools such as
[jobgraph](https://github.com/NordicHPC/jobgraph) and
[sonalyze](https://github.com/NAICNO/Jobanalyzer/tree/main/code/sonalyze) ingest well-defined and
simply-created sonar data, process it and present it in specialized ways, removing those burdens
from sonar.


## Changes in v0.6.0

**This tool focuses on how resources are used**. What is actually running.  Its
focus is not (anymore) whether and how resources are under-used compared to
Slurm allocations. But this functionality can be re-inserted.

**We have rewritten it from Python to Rust**. The motivation was to have one
self-contained binary, without any other dependencies or environments to load,
so that the call can execute in milliseconds and so that it has minimal impact
on the resources on a large computing cluster. You can find the Python version
on the [python](https://github.com/NordicHPC/sonar/tree/python) branch.

Versions through 0.5.0 are available on [PyPI](https://pypi.org/project/sonar/).

You can find the old code on the
[with-slurm-data](https://github.com/NordicHPC/sonar/tree/with-slurm-data)
branch.
