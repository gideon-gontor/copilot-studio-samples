# Checking an agent's answer with If/Else

A small Copilot Studio workflow. An agent reads a support ticket and returns five fields, then an If/Else step checks them. If the values are right the run takes the **Valid** branch, and if not it takes **Else**.

The [article](https://gontor.co.uk/blog/copilot-studio-workflow-agent-structured-output-validation/) covers the build and a fault that sent every run to Else, even when the agent's answer was correct. Each comparison value had a hidden line break at the end. The script here finds those.

## Check your own condition

You need PowerShell 7. The script doesn't sign in to anything or use Copilot Credits.

1. In your workflow, select the If/Else step, then **More options** > **Code view**.
2. Select **Copy code to clipboard**.
3. Run:

   ```powershell
   ./Find-HiddenLineBreaks.ps1
   ```

To see what a fault looks like, run it on the condition from my first build. It lists four values, each ending in `\n`:

```powershell
./Find-HiddenLineBreaks.ps1 -Path ./code-view/if-else-broken.json
```

## Build the workflow

These files are for reading and copying. I haven't packaged them as a solution, so you can't import them.

You need a non-production Copilot Studio environment and some Copilot Credits. My two test runs cost 12.83 and 3.95 credits.

1. Create a workflow with a **Manual** trigger and no inputs.
2. Add an **Agent** step and choose **New agent for this workflow**. Remove the Work IQ tool, and leave Knowledge, Request human assistance and Web search off.
3. Paste in the text from `agent-instructions.txt`. The ticket is made up.
4. Set **Output** to **Structured output** and add five Text properties: `ticketId`, `category`, `priority`, `recommendedTeam` and `reason`.
5. Add an **If/Else** step and name the first branch `Valid`. Put these five rows in one AND group, and don't press Enter in the Value box:

   | Field | Operator | Value |
   |---|---|---|
   | ticketId | Equals | INC-1001 |
   | category | Equals | Application access |
   | priority | Equals | High |
   | recommendedTeam | Equals | Application Support |
   | reason | Is not empty | |

6. Check the condition with the script, then save, publish and run. It should take **Valid**.
7. For the opposite test, change the last line of the instructions to `Responsible team: Service Desk`, then publish and run again. It should take **Else**. Change the line back afterwards.

Both branches are empty, so nothing happens after the check. Add your own steps to each one.

## Where things are

- `Find-HiddenLineBreaks.ps1` is the check.
- `agent-instructions.txt` and `output-schema.json` are the agent's instructions and its five fields.
- `code-view/` has the If/Else step as Code view showed it, before and after the fix.
- `workflow-definition.json` is the finished workflow. I took out the designer layout and connection details, and added a note to each step saying why it's there.

I ran both tests on 12 December 2026 in a demonstration tenant. The IDs in these files are placeholders.

## Licence

[MIT](../LICENSE)
