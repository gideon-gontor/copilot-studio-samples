# Power Platform governance plugin

A Microsoft 365 Copilot plugin that checks a Power Platform solution before it's deployed. It has one agent, a Solution Review skill and a connector to Microsoft's public Learn MCP server. It only reviews; it can't approve or deploy anything.

The [article](https://gontor.co.uk/blog/work-iq-dev-tools-power-platform-governance-plugin/) covers the build and the tests. I ran it on 19 December 2026 with wiqd 1.4.0.

**Test it in the host you plan to use.** In Cowork the plugin used the connector and followed the skill. In Copilot chat the agent never called the connector, and it ignored the skill on two checks.

## What you need

- Node.js 24.15 or later and PowerShell 7
- wiqd: `npm install -g @microsoft/wiqd`. Read the licence terms and accept them yourself before you start
- A non-production Microsoft 365 tenant with Copilot, where custom app upload is on

## Run it

1. In `appPackage/manifest.json`, replace the developer name and the three example.com links with your own.

2. Sign in, check the source and provision:

   ```powershell
   wiqd auth login --interactive
   wiqd plugin validate --mode source --env dev
   wiqd plugin provision --env dev
   ```

3. Open the Copilot chat or Cowork link that provisioning prints, and ask: "Review my solution ContosoExpenses before it goes to test."

4. When you've finished, remove it:

   ```powershell
   wiqd plugin delete --env dev --yes
   ```

Raise `version` in `manifest.json` each time you provision again, or it fails. Provisioning writes your app and title IDs into `env/.env.dev`, so don't commit that file afterwards.

## Where things are

- `appPackage/instruction.txt` is what the agent is told to do, and what it must not do.
- `appPackage/skills/solution-review/SKILL.md` has the review steps: publisher, naming, environment variables, connection references and managed state.
- `appPackage/manifest.json` registers the agent, the skill and the connector.

## Licence

[MIT](../LICENSE). The project scaffold comes from the Microsoft 365 Agents Toolkit, also under MIT: see [LICENSE-MICROSOFT.txt](LICENSE-MICROSOFT.txt).
