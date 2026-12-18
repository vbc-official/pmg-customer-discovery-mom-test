import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
