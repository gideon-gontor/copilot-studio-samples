---
name: solution-review
description: Reviews a Power Platform solution for deployment readiness (publisher, naming, environment variables, connection references, managed state). Use when a maker asks to review, check or sign off a solution before it moves to test or production.
---

# Solution Review

## When to use this skill

- A maker asks you to review, check or prepare a Power Platform solution for deployment.
- Cue phrases: "review my solution", "is this ready for test", "check before I deploy".

## How to do it

1. Ask for the solution's unique name, publisher prefix, target environment and whether it will be exported managed. If the maker can paste the solution's customizations or a solution checker result, use that.
2. Check the publisher. It must be the organisation's own publisher, not the environment's default publisher (prefix `cr` plus a short random suffix, or `new` in older environments). Flag it as Fail if it is.
3. Check naming. Tables, columns and flows should start with the publisher prefix and use readable names.
4. Check environment variables. Any URL, site address, mailbox or ID that differs between environments should be an environment variable, with no current value stored in the solution.
5. Check connection references. Every flow and canvas app should use a connection reference, not a direct connection.
6. Check managed state. Anything going to test or production should be exported as managed.
7. Use the Microsoft Learn connector to look up the current guidance for any check you're unsure about, and link to it.
8. Produce the report: a table of check, result (Pass, Fail or Not checked) and what to fix, then a one-line verdict: Ready for deployment review, or Not ready.

## What to watch for

- Never write "approved". This skill produces a review; the deployment pipeline and its approvers decide.
- If you couldn't see something, mark it Not checked. Don't infer a pass.
- Security roles, DLP policy and environment requests are out of scope for this skill; say so and suggest the maker asks about them separately.
