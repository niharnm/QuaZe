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
                    <span className="preview-state__dot"></span> Plan preview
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
                    <p className="label label--lime">Golden workflow</p>
                    <h2>Tomorrow Brief</h2>
                </div>
                <p><strong>7</strong> ordered blocks</p>
            </div>

            <div className="workflow-route" aria-label="Seven-step QuaZe workflow">
                <div className="workflow-route__line" aria-hidden="true"></div>

                <div className="route-step route-step--ready">
                    <span className="route-step__number">01</span>
                    <span>
                        <small>Trigger</small>
                        <strong>Run Now</strong>
                    </span>
                    <em>Ready</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">02</span>
                    <span>
                        <small>Calendar</small>
                        <strong>Read Calendar</strong>
                    </span>
                    <em>Read only</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">03</span>
                    <span>
                        <small>Demo vault</small>
                        <strong>Search Vault</strong>
                    </span>
                    <em>Path scoped</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">04</span>
                    <span>
                        <small>Agent</small>
                        <strong>Draft Brief</strong>
                    </span>
                    <em>Cited</em>
                </div>
                <div className="route-step route-step--approval">
                    <span className="route-step__number">05</span>
                    <span>
                        <small>Human gate</small>
                        <strong>Approval</strong>
                    </span>
                    <em>Required</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">06</span>
                    <span>
                        <small>Output</small>
                        <strong>Save Brief</strong>
                    </span>
                    <em>After approval</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">07</span>
                    <span>
                        <small>Result</small>
                        <strong>Open Result</strong>
                    </span>
                    <em>Final step</em>
                </div>
            </div>

            <div className="workflow-preview__foot">
                <span>Dedicated demo sources · nothing written yet</span>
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
                    <a href="#how">How it works</a>
                    <a href="#safety">Safety</a>
                    <a className="nav-cta" href="#workflow">See seven steps</a>
                </nav>
            </header>

            <main>
                <section className="hero">
                    <div className="hero__copy">
                        <p className="eyebrow">
                            <span></span>
                            Local-first meeting prep · Built in Jac
                        </p>
                        <h1>
                            Start tomorrow
                            <span>already briefed.</span>
                        </h1>
                        <p className="hero__lede">
                            QuaZe turns one prompt into an editable seven-block
                            Jac workflow. It gathers tomorrow's meetings and
                            matching notes, drafts a cited brief, and waits for
                            your approval before saving anything.
                        </p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#workflow">
                                Inspect the seven steps <span aria-hidden="true">↘</span>
                            </a>
                            <a className="button button--quiet" href="#safety">
                                See the safety boundary
                            </a>
                        </div>
                        <p className="hero__note">
                            <span aria-hidden="true">✓</span>
                            Dedicated QuaZe Demo calendar and vault only
                        </p>
                    </div>

                    <div className="hero__visual">
                        <span className="orbit-tag orbit-tag--calendar">
                            <span className="orbit-tag__icon">CAL</span> Read only
                        </span>
                        <span className="orbit-tag orbit-tag--vault">
                            <span className="orbit-tag__icon">MD</span> Demo vault
                        </span>
                        <WorkflowPreview />
                    </div>
                </section>

                <section className="proof-strip" aria-label="QuaZe product facts">
                    <p>One prompt becomes</p>
                    <div><strong>01</strong><span>An editable Jac graph</span></div>
                    <div><strong>02</strong><span>A cited meeting brief</span></div>
                    <div><strong>03</strong><span>A visible execution trace</span></div>
                </section>

                <section className="process-section" id="how">
                    <div className="section-intro">
                        <p className="label">How it works</p>
                        <h2>Gather.<br />Draft. Approve.</h2>
                        <p>
                            QuaZe does one complete job: prepare tomorrow's
                            meeting brief from bounded sources, show every step,
                            and stop before the only write.
                        </p>
                    </div>

                    <div className="process-list">
                        <article className="process-row">
                            <span className="process-row__index">A</span>
                            <div className="process-row__copy">
                                <p className="label">Gather</p>
                                <h3>Only tomorrow. Only the sources you set aside.</h3>
                                <p>
                                    QuaZe reads the dedicated QuaZe Demo calendar,
                                    then searches only the path-contained demo
                                    vault for notes matching those meetings.
                                </p>
                            </div>
                            <div className="compile-graphic" aria-hidden="true">
                                <div className="prompt-fragment">
                                    <span>TOMORROW</span>
                                    <p>2 meetings in the QuaZe Demo calendar</p>
                                </div>
                                <strong>→</strong>
                                <div className="mini-blocks">
                                    <span>Calendar read</span>
                                    <span>Vault search</span>
                                    <span>Matched context</span>
                                </div>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">B</span>
                            <div className="process-row__copy">
                                <p className="label">Draft</p>
                                <h3>A useful brief with receipts.</h3>
                                <p>
                                    The draft cites the meeting and note records
                                    it used, excludes irrelevant notes, and marks
                                    missing context instead of inventing it.
                                </p>
                            </div>
                            <div className="citation-card" aria-hidden="true">
                                <span>SOURCE EVIDENCE</span>
                                <strong>Apex design review</strong>
                                <small>↳ Apex Project.md</small>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">C</span>
                            <div className="process-row__copy">
                                <p className="label">Approve + save</p>
                                <h3>The write waits for you.</h3>
                                <p>
                                    Approval pauses the persisted run immediately
                                    before Save Brief. Approve once, then the
                                    same run writes one idempotent file and opens
                                    the result.
                                </p>
                            </div>
                            <div className="approval-card" aria-hidden="true">
                                <div>
                                    <span>!</span>
                                    <p>
                                        <small>Approval required</small>
                                        <strong>Save Tomorrow Brief.md?</strong>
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
                            Useful enough to act.
                            <span>Bounded enough to trust.</span>
                        </h2>
                    </div>

                    <div className="safety-grid">
                        <article>
                            <span aria-hidden="true">↘</span>
                            <h3>Bounded retrieval</h3>
                            <p>
                                Calendar is read-only and limited to the demo
                                calendar. Vault access stays inside the demo path.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">||</span>
                            <h3>Real approval pause</h3>
                            <p>
                                Approval sits immediately before Save Brief and
                                resumes the same run without repeating work.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">↗</span>
                            <h3>Traceable artifact</h3>
                            <p>
                                Step status, source evidence, approval, and the
                                final file remain linked in Jac graph state.
                            </p>
                        </article>
                    </div>

                    <div className="not-list">
                        <span>This build does not</span>
                        <ul>
                            <li>read personal calendars</li>
                            <li>write to Calendar</li>
                            <li>run arbitrary commands</li>
                            <li>label fixtures as live</li>
                        </ul>
                    </div>
                </section>

                <section className="closing-section">
                    <p className="label">The complete golden workflow</p>
                    <h2>
                        Two meetings. One cited brief.
                        <span>You approve the save.</span>
                    </h2>
                    <a className="button button--primary" href="#workflow">
                        See the seven steps <span aria-hidden="true">↑</span>
                    </a>
                    <div className="closing-route" aria-hidden="true">
                        <span></span><span></span><span></span><span></span>
                        <span></span><span></span><span></span>
                    </div>
                </section>
            </main>

            <footer className="site-footer">
                <BrandMark />
                <p>JacHacks SF 2026 · Local-first meeting preparation</p>
                <a href="#top">Back to top ↑</a>
            </footer>
        </div>;
}
