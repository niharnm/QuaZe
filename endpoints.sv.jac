"""Swirl public walker boundary.

The signatures in this module are frozen for parallel client and runtime work.
The integration lead will replace the baseline bodies as runtime services land.
"""

import from contracts { DemoState, WorkflowSpec }
import from workflow { initial_demo_state }

walker:pub compile_prompt {
    has prompt: str,
        reports: list[DemoState] = [];

    can compile with Root entry {
        report initial_demo_state(
            compiler_mode="deterministic",
            compiler_notice=(
                "Golden workflow loaded. Hosted prompt compilation is not "
                "configured."
            )
        );
    }
}

walker:pub validate_workflow {
    has workflow: WorkflowSpec,
        reports: list[DemoState] = [];

    can validate with Root entry {
        report initial_demo_state(
            compiler_notice="Runtime validation is pending integration."
        );
    }
}

walker:pub reorder_blocks {
    has workflow: WorkflowSpec,
        block_id: str,
        direction: str,
        reports: list[DemoState] = [];

    can reorder with Root entry {
        report initial_demo_state(
            compiler_notice="Block reordering is pending integration."
        );
    }
}

walker:pub start_run {
    has workflow: WorkflowSpec,
        connector_mode: str = "fixture",
        reports: list[DemoState] = [];

    can start with Root entry {
        report initial_demo_state(
            compiler_notice="Run execution is pending integration."
        );
    }
}

walker:pub approve_run {
    has run_id: str,
        approved: bool,
        reports: list[DemoState] = [];

    can approve with Root entry {
        report initial_demo_state(
            compiler_notice="Approval resume is pending integration."
        );
    }
}

walker:pub get_run {
    has run_id: str,
        reports: list[DemoState] = [];

    can get with Root entry {
        report initial_demo_state(
            compiler_notice="Persisted run lookup is pending integration."
        );
    }
}
