#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="254"
SKILL_SLUG="pmg-customer-discovery-mom-test"
REPO_URL="https://github.com/vbc-official/pmg-customer-discovery-mom-test.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Riskiest Assumption to Test" "The core hypothesis about user pain, frequency, or willingness to switch that could invalidate the initiative."
  printf '  - %s: %s\n' "Target Participant Profile" "Specific role, company size, or usage behavior of interviewees to recruit."
  printf '  - %s: %s\n' "Current Product Context" "Brief summary of what exists today or what problem domain is being explored (kept hidden during early questions)."
  printf '  - %s: %s\n' "Decision Threshold" "What signal would confirm or falsify the hypothesis after 5 to 10 interviews."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Mom-Test compliant interview script with opening context, past-behavior prompts, and commitment asks."
  printf '%s\n' "2. [ ] Banned-question check confirming zero hypothetical or leading prompts."
  printf '%s\n' "3. [ ] Structured interview synthesis matrix separating observed facts, workarounds, and commitments."
  printf '%s\n' "4. [ ] Go / Pivot / Kill recommendation tied to the initial riskiest assumptions."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Identify the 3 Riskiest Assumptions"
  printf '   - %s\n' "List the biggest unknowns about the problem (frequency, severity, current workaround, budget owner)."
  printf '   - %s\n' "Convert each unknown into a non-leading, past-behavior question."
  printf '%s\n' "2. Build a Mom-Test Interview Guide"
  printf '   - %s\n' "Draft 5 to 7 open-ended prompts anchored in recent events (e.g., 'Walk me through the last time you did X')."
  printf '   - %s\n' "Add follow-up probes: 'What did you try before that?', 'How much time/money did that cost?', 'What happens if you ignore it?'"
  printf '%s\n' "3. Run the Interview Without Pitching"
  printf '   - %s\n' "Hold back your solution idea for at least the first 75% of the call so you do not bias their story."
  printf '   - %s\n' "Deflect compliments ('I love that idea') by asking 'Why would that matter in your workflow last week?'"
  printf '%s\n' "4. Test Commitment Before Closing"
  printf '   - %s\n' "If exploring a new capability, ask for a real commitment: intro to a decision maker, sharing sample data, or a paid pilot."
  printf '   - %s\n' "Note polite brush-offs ('Keep me posted when it launches') as zero-signal non-commitments."
  printf '%s\n' "5. Synthesize Facts Over Opinions"
  printf '   - %s\n' "Tag notes into Facts (observed behaviors, tools, costs), Emotions (frustration, urgency), and Commitments."
  printf '   - %s\n' "Summarize patterns across 5+ interviews and decide whether to proceed, pivot the problem, or kill the idea."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Banned Questions List: Never ask 'Would you use X?', 'How much would you pay for Y?', or 'Do you think Z is a good idea?'"
  printf '  * %s\n' "The 80/20 Listening Rule: The interviewee should speak for at least 80% of the session."
  printf '  * %s\n' "Workaround Test: If a user has built zero workarounds (spreadsheets, scripts, manual reminders), the pain is rarely urgent enough to buy."
  printf '  * %s\n' "Minimum Sample: Conduct at least 5 interviews per target segment before drawing directional conclusions."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
