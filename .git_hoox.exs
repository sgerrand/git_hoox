%{
  hooks: [
    pre_commit: [
      {GitHoox.Hooks.Format, []},
      {GitHoox.Hooks.Credo, strict: true},
      {GitHoox.Hooks.Mix, task: "compile", args: ["--warnings-as-errors"]},
      {GitHoox.Hooks.Mix, task: "deps.unlock", args: ["--check-unused"]},
      # Checks every workflow, but only when a commit touches one of these files.
      # Needs arbitre on PATH; without it the hook fails.
      {GitHoox.Hooks.Shell,
       run: "arbitre",
       files: [
         ".github/workflows/*.yml",
         ".github/workflows/*.yaml",
         ".github/dependabot.yml",
         ".github/dependabot.yaml",
         ".github/arbitre.yaml"
       ]}
    ],
    pre_push: [
      # The suite spins up real temp git repos and takes well over the
      # 30s default on a cold build.
      {GitHoox.Hooks.Test, scope: :stale, timeout: 300_000}
    ]
  ]
}
