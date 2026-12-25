# benny

benny gives you two grok build automations for slack issue reports. one triages each report. the other reproduces confirmed bugs and may prepare a small draft fix. it is an opt-in Grok Build-only pack.

**human approval gate:** every Slack reply and every issue-tracker ticket create/update must pause first. draft the exact thread reply and ticket payload, show them to the operator, and wait for explicit go-ahead before posting to Slack or mutating tickets.

the files in this directory are dormant setup and automation sources. they do not appear as slash skills.

## set it up

1. point grok build at [`FOR_AGENTS.md`](./FOR_AGENTS.md) and name the target repository.
2. let setup merge this whole directory into the target at `.cursor/automations/benny/`. it must preserve destination-only files and review conflicts instead of overwriting local edits.
3. let setup enable vstack in the target repository's `.cursor/settings.json` for shared dependencies:

```json
{
	"plugins": {
		"vstack": { "enabled": true }
	}
}
```

4. keep user-owned configuration outside the copied pack, for example in `.cursor/benny/`. adapt [`configuration.example.yaml`](./templates/configuration.example.yaml) and [`feature-map.example.md`](./skills/reproduce-and-fix-issues/references/feature-map.example.md).
5. commit `.cursor/settings.json`, `.cursor/automations/benny/`, and any secret-free configuration before enabling either automation.
6. review each new automation draft or update existing automations in their editors. then send a harmless test report and verify every source-channel post stays in the original thread.
