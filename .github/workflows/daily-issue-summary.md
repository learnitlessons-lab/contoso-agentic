---
description: Once a day, sum up the open issues of this repository in one new issue.
on:
  schedule: daily
  workflow_dispatch:
permissions:
  contents: read
  issues: read
engine: copilot
tools:
  github:
    toolsets: [issues]
safe-outputs:
  create-issue:
    title-prefix: "[daily summary] "
    labels: [report]
    max: 1
---

# Daily issue summary

Read the open issues of this repository.
Write one short summary: how many issues are open, the three oldest, and anything labelled bug.
Create ONE issue with that summary. Do not change, close or comment on any other issue.
