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
                <span>Tomorrow / QZ-01</span>
                <span className="preview-state">
                    <span className="preview-state__dot"></span> Preview
                </span>
            </div>

            <div className="workflow-preview__summary">
                <div>
                    <p className="label label--lime">Demo schedule</p>
                    <h2>Tomorrow brief</h2>
                </div>
                <p><strong>2</strong> meetings found</p>
            </div>

            <div className="workflow-route" aria-label="Seven-step QuaZe workflow">
                <div className="workflow-route__line" aria-hidden="true"></div>

                <div className="route-step route-step--ready">
                    <span className="route-step__number">01</span>
                    <span>
                        <small>Trigger</small>
                        <strong>Run now</strong>
                    </span>
                    <em>Ready</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">02</span>
                    <span>
                        <small>Calendar</small>
                        <strong>Read tomorrow</strong>
                    </span>
                    <em>Read only</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">03</span>
                    <span>
                        <small>Obsidian</small>
                        <strong>Match notes</strong>
                    </span>
                    <em>Scoped</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">04</span>
                    <span>
                        <small>Jac agent</small>
                        <strong>Draft brief</strong>
                    </span>
                    <em>Cited</em>
                </div>
                <div className="route-step route-step--approval">
                    <span className="route-step__number">05</span>
                    <span>
                        <small>Required gate</small>
                        <strong>Your approval</strong>
                    </span>
                    <em>Always</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">06</span>
                    <span>
                        <small>One file</small>
                        <strong>Save brief</strong>
                    </span>
                    <em>After approval</em>
                </div>
                <div className="route-step">
                    <span className="route-step__number">07</span>
                    <span>
                        <small>Result</small>
                        <strong>Open in Obsidian</strong>
                    </span>
                    <em>Final step</em>
                </div>
            </div>

            <div className="workflow-preview__foot">
                <span>Fixture preview — nothing has been written</span>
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
                    <a className="nav-cta" href="#workflow">View workflow</a>
                </nav>
            </header>

            <main>
                <section className="hero">
                    <div className="hero__copy">
                        <p className="eyebrow">
                            <span></span>
                            Built for your Mac · Powered by Jac
                        </p>
                        <h1>
                            Prepare tomorrow
                            <span>before tomorrow starts.</span>
                        </h1>
                        <p className="hero__lede">
                            QuaZe turns tomorrow's meetings and the notes you
                            choose into one cited brief. You inspect every step.
                            Nothing is saved until you approve it.
                        </p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#workflow">
                                Trace the workflow <span aria-hidden="true">↘</span>
                            </a>
                            <a className="button button--quiet" href="#how">
                                See what it reads
                            </a>
                        </div>
                        <p className="hero__note">
                            <span aria-hidden="true">✓</span>
                            Dedicated demo Calendar and vault only
                        </p>
                    </div>

                    <div className="hero__visual">
                        <span className="orbit-tag orbit-tag--calendar">
                            <span className="orbit-tag__icon">CAL</span> Tomorrow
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
                        <h2>Context in.<br />Confidence out.</h2>
                        <p>
                            QuaZe is deliberately narrow. It prepares a useful
                            brief for tomorrow, shows its work, and stops at the
                            exact moment your judgment is needed.
                        </p>
                    </div>

                    <div className="process-list">
                        <article className="process-row">
                            <span className="process-row__index">A</span>
                            <div className="process-row__copy">
                                <p className="label">Gather</p>
                                <h3>Read the day, not your whole life.</h3>
                                <p>
                                    QuaZe checks a bounded tomorrow window in a
                                    dedicated Calendar, then searches only the
                                    demo vault you give it.
                                </p>
                            </div>
                            <div className="gather-graphic" aria-hidden="true">
                                <div className="calendar-sheet">
                                    <span>TMR</span><strong>→</strong>
                                </div>
                                <div className="note-stack">
                                    <span></span><span></span><span></span>
                                </div>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">B</span>
                            <div className="process-row__copy">
                                <p className="label">Draft</p>
                                <h3>Know where every detail came from.</h3>
                                <p>
                                    Meeting records and matched notes stay
                                    attached as evidence. Missing context is
                                    marked instead of quietly invented.
                                </p>
                            </div>
                            <div className="citation-card" aria-hidden="true">
                                <span>SOURCE 02</span>
                                <strong>Apex design review</strong>
                                <small>↳ projects/apex.md</small>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">C</span>
                            <div className="process-row__copy">
                                <p className="label">Decide</p>
                                <h3>The agent waits. You decide.</h3>
                                <p>
                                    The workflow pauses before its only write.
                                    Approve the draft, then QuaZe saves exactly
                                    one brief and opens the result.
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
                            A useful agent should be easy to inspect
                            <span>and easy to stop.</span>
                        </h2>
                    </div>

                    <div className="safety-grid">
                        <article>
                            <span aria-hidden="true">↘</span>
                            <h3>Bounded reads</h3>
                            <p>
                                Tomorrow's window. One dedicated calendar. One
                                dedicated vault. No wandering.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">||</span>
                            <h3>Real pause</h3>
                            <p>
                                The Jac workflow persists its state and waits
                                before Save Brief can run.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">↗</span>
                            <h3>Traceable output</h3>
                            <p>
                                Each step records evidence, status, and the
                                source path behind the final brief.
                            </p>
                        </article>
                    </div>

                    <div className="not-list">
                        <span>QuaZe does not</span>
                        <ul>
                            <li>send email</li>
                            <li>change Calendar</li>
                            <li>run arbitrary commands</li>
                            <li>hide fixture data as live</li>
                        </ul>
                    </div>
                </section>

                <section className="closing-section">
                    <p className="label">A calmer start to the day</p>
                    <h2>
                        Two meetings.
                        <span>One file. Zero last-minute scavenger hunts.</span>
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
