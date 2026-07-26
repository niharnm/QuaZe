"""QuaZe public landing page."""

import "./styles.css";

def BrandMark -> JsxElement {
    return
        <a className="brand" href="#top" aria-label="QuaZe home">
            <span className="brand__mark" aria-hidden="true">
                <span>Q</span>
                <span>Z</span>
            </span>
            <span>QuaZe</span>
        </a>;
}

def WorkflowPreview -> JsxElement {
    return
        <div className="workflow-preview" id="workflow">
            <div className="workflow-preview__bar">
                <div className="window-controls" aria-hidden="true">
                    <span></span><span></span><span></span>
                </div>
                <span>Workflow / QZ-01</span>
                <span className="preview-state">
                    <span className="preview-state__dot"></span> Validated
                </span>
            </div>

            <div className="workflow-preview__prompt">
                <span>Prompt</span>
                <p>
                    “Before tomorrow's meetings, check my calendar, find matching
                    notes, draft a brief, and ask before saving it.”
                </p>
                <strong>Compiled →</strong>
            </div>

            <div className="workflow-preview__summary">
                <div>
                    <p className="label label--lime">Editable Jac graph</p>
                    <h2>Meeting-prep agent</h2>
                </div>
                <p><strong>7</strong> typed blocks</p>
            </div>

            <div className="workflow-route" aria-label="Seven-step QuaZe workflow">
                <div className="workflow-route__line" aria-hidden="true"></div>

                <div className="route-step route-step--ready">
                    <span className="route-step__number">01</span>
                    <span>
                        <small>Trigger</small>
                        <strong>Run now</strong>
                    </span>
                    <em>run_request</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">02</span>
                    <span>
                        <small>Connector</small>
                        <strong>Read Calendar</strong>
                    </span>
                    <em>calendar.read</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">03</span>
                    <span>
                        <small>MCP connector</small>
                        <strong>Search Obsidian</strong>
                    </span>
                    <em>vault.read</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">04</span>
                    <span>
                        <small>Agent</small>
                        <strong>Draft brief</strong>
                    </span>
                    <em>brief_markdown</em>
                </div>
                <div className="route-step route-step--approval">
                    <span className="route-step__number">05</span>
                    <span>
                        <small>Human gate</small>
                        <strong>Approval</strong>
                    </span>
                    <em>required</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">06</span>
                    <span>
                        <small>Output</small>
                        <strong>Save brief</strong>
                    </span>
                    <em>vault.write</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">07</span>
                    <span>
                        <small>Mac action</small>
                        <strong>Open in Obsidian</strong>
                    </span>
                    <em>artifact</em>
                </div>
            </div>

            <div className="workflow-preview__foot">
                <span>Golden demo template · editable before run</span>
                <span>7 nodes · 6 edges</span>
            </div>
        </div>;
}

def:pub app -> JsxElement {
    return
        <div className="page" id="top">
            <header className="site-header">
                <BrandMark />
                <nav aria-label="Primary navigation">
                    <a href="#how">Product</a>
                    <a href="#safety">Trust model</a>
                    <a className="nav-cta" href="#workflow">See the graph</a>
                </nav>
            </header>

            <main>
                <section className="hero">
                    <div className="hero__copy">
                        <p className="eyebrow">
                            <span></span>
                            Scratch for personal AI agents
                        </p>
                        <h1>
                            Turn intentions
                            <span>into visible agents.</span>
                        </h1>
                        <p className="hero__lede">
                            Describe a workflow in plain English. QuaZe turns it
                            into typed blocks you can inspect, rearrange, and
                            validate before bounded tools act on your Mac.
                        </p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#workflow">
                                See prompt become graph <span aria-hidden="true">↘</span>
                            </a>
                            <a className="button button--quiet" href="#how">
                                Understand the product
                            </a>
                        </div>
                        <p className="hero__note">
                            <span aria-hidden="true">◇</span>
                            Current prototype: one controlled Calendar + Obsidian workflow
                        </p>
                    </div>

                    <div className="hero__visual">
                        <span className="orbit-tag orbit-tag--calendar">
                            <span className="orbit-tag__icon">MCP</span> Bounded tools
                        </span>
                        <span className="orbit-tag orbit-tag--vault">
                            <span className="orbit-tag__icon">JAC</span> Graph state
                        </span>
                        <WorkflowPreview />
                    </div>
                </section>

                <section className="proof-strip" aria-label="QuaZe product facts">
                    <p>One prompt becomes</p>
                    <div><strong>01</strong><span>An editable Jac graph</span></div>
                    <div><strong>02</strong><span>A human-approved action</span></div>
                    <div><strong>03</strong><span>An auditable run trace</span></div>
                </section>

                <section className="process-section" id="how">
                    <div className="section-intro">
                        <p className="label">The product loop</p>
                        <h2>Say it.<br />Shape it. Run it.</h2>
                        <p>
                            Prompting and editing are not separate modes. Both
                            produce the same graph—the source of truth QuaZe
                            validates, executes, pauses, and records.
                        </p>
                    </div>

                    <div className="process-list">
                        <article className="process-row">
                            <span className="process-row__index">A</span>
                            <div className="process-row__copy">
                                <p className="label">Describe</p>
                                <h3>Start with the outcome, not a setup screen.</h3>
                                <p>
                                    Tell QuaZe what should happen in words you
                                    already use. A typed compiler maps the goal
                                    only to supported blocks and connectors.
                                </p>
                            </div>
                            <div className="compile-graphic" aria-hidden="true">
                                <div className="prompt-fragment">
                                    <span>YOU</span>
                                    <p>“Check tomorrow, find notes, ask before saving.”</p>
                                </div>
                                <strong>→</strong>
                                <div className="mini-blocks">
                                    <span>Calendar</span>
                                    <span>Agent</span>
                                    <span>Approval</span>
                                </div>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">B</span>
                            <div className="process-row__copy">
                                <p className="label">Inspect + edit</p>
                                <h3>See the plan before the plan can act.</h3>
                                <p>
                                    Every block exposes its inputs, outputs,
                                    permissions, and connector. Rearrange the
                                    flow, then deterministic validation catches
                                    unsafe cycles and missing approval gates.
                                </p>
                            </div>
                            <div className="citation-card" aria-hidden="true">
                                <span>GRAPH VALIDATION</span>
                                <strong>Safe to run</strong>
                                <small>7 typed blocks · Approval before write</small>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">C</span>
                            <div className="process-row__copy">
                                <p className="label">Run + trace</p>
                                <h3>Let the workflow move—not your trust boundary.</h3>
                                <p>
                                    QuaZe calls bounded connectors, records each
                                    step, and genuinely pauses at Approval. The
                                    same persisted run resumes only after you
                                    decide.
                                </p>
                            </div>
                            <div className="approval-card" aria-hidden="true">
                                <div>
                                    <span>!</span>
                                    <p>
                                        <small>Approval required</small>
                                        <strong>Allow vault.write?</strong>
                                    </p>
                                </div>
                                <span className="approval-card__button">Approve</span>
                            </div>
                        </article>
                    </div>
                </section>

                <section className="safety-section" id="safety">
                    <div className="safety-heading">
                        <p className="label label--lime">The boundary is the product</p>
                        <h2>
                            Inspect before it acts.
                            <span>Audit after it runs.</span>
                        </h2>
                    </div>

                    <div className="safety-grid">
                        <article>
                            <span aria-hidden="true">↘</span>
                            <h3>Typed, allowlisted blocks</h3>
                            <p>
                                The model can interpret intent. It cannot invent
                                tools, grant permissions, or bypass validation.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">||</span>
                            <h3>Approval is graph state</h3>
                            <p>
                                Sensitive work pauses at a real Approval block
                                and resumes the same persisted run.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">↗</span>
                            <h3>Evidence stays attached</h3>
                            <p>
                                Connector calls, step states, approval, and the
                                created artifact remain linked in the Jac graph.
                            </p>
                        </article>
                    </div>

                    <div className="not-list">
                        <span>The prototype does not</span>
                        <ul>
                            <li>run arbitrary commands</li>
                            <li>control the whole computer</li>
                            <li>modify Calendar</li>
                            <li>present fixtures as live data</li>
                        </ul>
                    </div>
                </section>

                <section className="closing-section">
                    <p className="label">QuaZe · Agentic AI · JacHacks SF 2026</p>
                    <h2>
                        Make the plan visible.
                        <span>Then let the agent move.</span>
                    </h2>
                    <a className="button button--primary" href="#workflow">
                        Inspect the demo graph <span aria-hidden="true">↑</span>
                    </a>
                    <div className="closing-route" aria-hidden="true">
                        <span></span><span></span><span></span><span></span>
                        <span></span><span></span><span></span>
                    </div>
                </section>
            </main>

            <footer className="site-footer">
                <BrandMark />
                <p>Turn intentions into visible agents · Built with Jac + MCP</p>
                <a href="#top">Back to top ↑</a>
            </footer>
        </div>;
}
