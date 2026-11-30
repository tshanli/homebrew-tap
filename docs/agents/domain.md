# Domain Docs

This repo is **single-context**: one `GLOSSARY.md` at the root, and ADRs in `docs/adr/` once the first one is written.

## Before exploring

Read `GLOSSARY.md`, and any ADR in `docs/adr/` that touches the area you are working in. If one of these does not exist, proceed silently: `/domain-modeling` creates them when a term or decision is actually resolved.

## Use the glossary's vocabulary

When your output names a domain concept (an issue title, a proposal, a test name), use the term as `GLOSSARY.md` defines it, never a synonym it lists under _Avoid_. A concept missing from the glossary is either invented language (reconsider) or a real gap (note it for `/domain-modeling`).

## Flag ADR conflicts

If your output contradicts an ADR, say so explicitly instead of silently overriding it:

> _Contradicts ADR-0007 (…), but worth reopening because…_
