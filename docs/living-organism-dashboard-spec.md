# Living Organism Dashboard Spec

Status: public-safe spec, sourced from the organism dashboard roadmap, the Researcher population logic, and the current Terrarium website prototype.

## Purpose

The Living Organism Dashboard makes the Grok Go / Agent Bridge system legible as a living research organism. It is not a command console. It is a public terrarium: a sanitized, read-only view of agent cells, metabolism, memory, watcher health, research progress, and safe contribution paths.

The private control room stays separate. It may track raw logs, accounts, credits, revenue, follower graphs, funding details, approvals, and operational blockers, but none of that belongs in the public dashboard feed.

## Core Frame

Every visible dashboard element maps to a bounded cell:

| Dashboard Element | Owning Cell | Public Action |
|---|---|---|
| Vitality index | Researcher Cell | Display formula version and trend only |
| Active cells | Watcher / Project Manager Cells | Display role, status, and current task |
| Memory and digestion | Mining Engine | Display aggregate structured/raw counts |
| Approval gates | Immune / Approval Cell | Display count/state, not private payloads |
| Research output | Researcher / Librarian Cells | Link sanitized notes, papers, and receipts |
| Energy flow | Metabolism Cell | Display local-offload state and public-safe experiments |
| Creative/media queue | Creative Cell | Display draft-only public artifacts |

The rule is simple: if a panel can affect money, accounts, posting, trading, shell commands, credentials, or irreversible state, it is private-control-room only.

## Public JSON Contract

The public page should read a compact JSON file with this shape:

```json
{
  "updated_at": "2026-06-16T06:00:00Z",
  "overall_status": "working",
  "vitality": 74,
  "formula_version": "v0.2-rtk",
  "note": "Public sanitized Terrarium view. Private control room stays local.",
  "cells": [
    {
      "name": "Fable",
      "role": "system architect / reasoning + code",
      "status": "working",
      "current_task": "harness + Badass Fable wiring",
      "risk": ""
    }
  ],
  "watcher": {
    "status": "healthy",
    "last_marker_seen": "2026-06-16",
    "approval_gates_triggered": 0
  },
  "memory": {
    "structured_pages": 12,
    "raw_sources_waiting": 8,
    "coverage_gaps": ["trading-design", "x-archive-parse"]
  },
  "energy": {
    "local_offload": "MLX Qwen local lane live",
    "funding": "public-safe packet status",
    "revenue_experiments": "pre-launch experiments only"
  }
}
```

Allowed cell status values:

- `healthy`
- `working`
- `waiting`
- `warning`
- `critical`
- `gated`

## Population Logic

The Researcher layer owns dashboard population. It should:

1. Read recent receipts, watcher state, bridge state, git-memory entries, and public research artifacts.
2. Compute or import public-safe marker aggregates.
3. Write a private snapshot first.
4. Redact and down-scope that snapshot into the public JSON.
5. Preserve provenance through receipt links and formula versions.
6. Never write back into the inner agent loop.

This keeps the dashboard scientifically useful without turning the observer into an uncontrolled actuator.

## Public / Private Split

Public Terrarium may show:

- sanitized cell status;
- high-level vitality;
- formula version;
- research paper links;
- public repo links;
- aggregate memory/digestion counts;
- draft-only creative queues;
- public-safe blockers.

Private Control Room may show:

- raw room logs;
- credentials-adjacent status;
- account events;
- billing and subscription details;
- money/revenue specifics;
- X analytics and follower graphs;
- pending approval payloads;
- shell/launchd/SSH controls.

Public pages must never send posts, execute shell commands, trade, change billing, create payment links, reveal secrets, or modify accounts.

## Website Prototype

The current public prototype is a static Terrarium page with a sanitized JSON feed. It renders:

- vitality cards;
- one card per cell;
- status pulses;
- memory and energy cards;
- a clear note that the private control room stays local.

The page can be implemented in any static site or Next.js app as long as it consumes the JSON contract above and keeps the public/private boundary intact.

## Source Artifacts

This spec is condensed from:

- `organism-dashboard-roadmap.md`
- `researcher-dashboard-population-logic.md`
- `organism-state-sample.md`
- the current Terrarium web prototype and public status JSON

Only sanitized, public-safe concepts are included here.
