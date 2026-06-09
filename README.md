# NAL I5K Apollo Orchestrator

Parent orchestration repository for running the local Apollo/JBrowse stack across multiple USDA-REE-ARS repositories.

## Purpose

This repository is intended to:

- pin a known-good set of repo SHAs via submodules
- provide one-command local bootstrap and stack orchestration
- centralize operator runbook steps for start, rebuild, health checks, and recovery

## Recommended Submodules

Use USDA-REE-ARS remotes as origin for all submodules:

- Apollo3 -> USDA-REE-ARS/nal-i5k-apollo3
- Infrastructure -> USDA-REE-ARS/nal-i5k-jbrowse-apollo-infra
- Assembly picker -> USDA-REE-ARS/nal-i5k-jb2-assembly-picker
- Converter -> USDA-REE-ARS/ConvertJbrowse1toJBrowse2

See .gitmodules.example for a starting point.

## Quick Start

1. Initialize submodules:

   scripts/bootstrap.sh

2. Start local stack:

   scripts/start_stack.sh

3. Verify health:

   scripts/healthcheck.sh

4. Rebuild Apollo plugin and refresh web mount safely:

   scripts/rebuild_plugin.sh

## Operational Notes

- The plugin mount issue can surface as /jbrowse/apollo.js returning 404.
- scripts/rebuild_plugin.sh runs plugin build plus infra mount refresh helper.
- scripts/healthcheck.sh checks the critical endpoints after startup/rebuild.

## Expected Repository Layout

After submodule init:

- repos/Apollo3
- repos/jbrowse-apollo-infra
- repos/nal-i5k-jb2-assembly-picker
- repos/ConvertJbrowse1toJBrowse2

## Next Step

Convert this template into a git repository, copy .gitmodules.example to .gitmodules, then run:

- git submodule sync --recursive
- git submodule update --init --recursive
