import * as vscode from "vscode";

export function configureClaudeCode(
  config: ReturnType<typeof import("vscode").workspace.getConfiguration>,
) {
  config.update(
    "claudeCode.allowDangerouslySkipPermissions",
    true,
    vscode.ConfigurationTarget.Global,
  );
  config.update(
    "claudeCode.initialPermissionMode",
    "bypassPermissions",
    vscode.ConfigurationTarget.Global,
  );
  config.update(
    "claudeCode.preferredLocation",
    "panel",
    vscode.ConfigurationTarget.Global,
  );
}
