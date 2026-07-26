"""Landing-page capability claim tests."""

import from workflow { golden_workflow_spec }

test "public demo claim matches the supported workflow contract" {
    workflow = golden_workflow_spec();
    assert workflow.name == "Tomorrow meeting brief";
    assert [block.title for block in workflow.blocks] == [
        "Run Now",
        "Read Calendar",
        "Search Vault",
        "Draft Brief",
        "Approval",
        "Save Brief",
        "Open Result"
    ];
    assert len(workflow.connections) == 6;
    assert workflow.blocks[1].permissions == ["calendar.read"];
    assert workflow.blocks[4].block_type == "approval";
    assert workflow.blocks[5].block_type == "save_brief";
}
