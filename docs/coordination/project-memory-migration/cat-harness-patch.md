# Proposed cat-harness changes (needs a PR to litlfred/cat-harness; not applied)

1. `skills/requirements/agent-workflow.json`, new statement:
   key `no-project-memory`, conformance SHALL, label "Durable project knowledge lives in the KG, beans and the repo, never in chat-app project memory". Requirement: an agent SHALL NOT store rulings, status, handoff or lessons in a chat-app / project memory store; it SHALL write them to the repo (rulings ledger), the beans branch, a PR/issue, or a KG node. Success criterion: a fact an agent learned is findable from the repo or beans by a sibling that has no access to the agent's private memory (verification: inspection). Actor: authoring-agent.
2. `skills/conduct/conduct-core/agent-memory.md`: add a first box: "This skill is about SUBAGENT memory under .claude/agent-memory/. The chat-app project memory is not a store (req:agent-workflow#no-project-memory)."
3. `sdlc/skills/sdlc-core/swarm-monitor.md` and `swarm-sibling-launch.md`: add to the swarm manager's and every sibling's prompt template: "Do not use project memory; write to beans, the rulings ledger, PRs, KG."
4. `skills/conduct/conduct-core/where-does-this-go.md`: new row 11 "Is this a fact I want a later session to know?" -> bean / rulings ledger / KG node, never project memory.
5. Handoff bean template (`epic-continuity-and-stall-handover`): first line "Do not use project memory".
