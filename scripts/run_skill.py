#!/usr/bin/env python3
"""Python runner and input validator for pmg-customer-discovery-mom-test."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "254",
  "slug": "pmg-customer-discovery-mom-test",
  "title": "Conducting Unbiased Customer Discovery Interviews Using The Mom Test",
  "description": "Plans and synthesizes customer discovery interviews using The Mom Test principles - focusing on past behaviors, concrete workflows, and real commitments rather than hypothetical opinions or leading feature pitches.",
  "category": "Product Management & Agile",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Riskiest Assumption to Test",
      "detail": "The core hypothesis about user pain, frequency, or willingness to switch that could invalidate the initiative."
    },
    {
      "field": "Target Participant Profile",
      "detail": "Specific role, company size, or usage behavior of interviewees to recruit."
    },
    {
      "field": "Current Product Context",
      "detail": "Brief summary of what exists today or what problem domain is being explored (kept hidden during early questions)."
    },
    {
      "field": "Decision Threshold",
      "detail": "What signal would confirm or falsify the hypothesis after 5 to 10 interviews."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Identify the 3 Riskiest Assumptions",
      "actions": [
        "List the biggest unknowns about the problem (frequency, severity, current workaround, budget owner).",
        "Convert each unknown into a non-leading, past-behavior question."
      ]
    },
    {
      "stepTitle": "Build a Mom-Test Interview Guide",
      "actions": [
        "Draft 5 to 7 open-ended prompts anchored in recent events (e.g., 'Walk me through the last time you did X').",
        "Add follow-up probes: 'What did you try before that?', 'How much time/money did that cost?', 'What happens if you ignore it?'"
      ]
    },
    {
      "stepTitle": "Run the Interview Without Pitching",
      "actions": [
        "Hold back your solution idea for at least the first 75% of the call so you do not bias their story.",
        "Deflect compliments ('I love that idea') by asking 'Why would that matter in your workflow last week?'"
      ]
    },
    {
      "stepTitle": "Test Commitment Before Closing",
      "actions": [
        "If exploring a new capability, ask for a real commitment: intro to a decision maker, sharing sample data, or a paid pilot.",
        "Note polite brush-offs ('Keep me posted when it launches') as zero-signal non-commitments."
      ]
    },
    {
      "stepTitle": "Synthesize Facts Over Opinions",
      "actions": [
        "Tag notes into Facts (observed behaviors, tools, costs), Emotions (frustration, urgency), and Commitments.",
        "Summarize patterns across 5+ interviews and decide whether to proceed, pivot the problem, or kill the idea."
      ]
    }
  ],
  "rules": [
    "Banned Questions List: Never ask 'Would you use X?', 'How much would you pay for Y?', or 'Do you think Z is a good idea?'",
    "The 80/20 Listening Rule: The interviewee should speak for at least 80% of the session.",
    "Workaround Test: If a user has built zero workarounds (spreadsheets, scripts, manual reminders), the pain is rarely urgent enough to buy.",
    "Minimum Sample: Conduct at least 5 interviews per target segment before drawing directional conclusions."
  ],
  "pitfalls": [
    "Pitching a mockup in minute 2 and mistaking polite praise for product-market validation.",
    "Asking leading questions like 'Wouldn't it be easier if this automated your report?'",
    "Treating feature requests literally ('Add a PDF export') without uncovering the underlying job ('My VP needs to read it offline').",
    "Interviewing friends or friendly power users instead of actual target buyers or churned accounts."
  ],
  "checklist": [
    "Mom-Test compliant interview script with opening context, past-behavior prompts, and commitment asks.",
    "Banned-question check confirming zero hypothetical or leading prompts.",
    "Structured interview synthesis matrix separating observed facts, workarounds, and commitments.",
    "Go / Pivot / Kill recommendation tied to the initial riskiest assumptions."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
