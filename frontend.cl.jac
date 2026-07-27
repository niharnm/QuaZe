"""Sqiwrl public landing page."""

import "./styles.css";

def BrandMark -> JsxElement {
    return
        <a className="brand" href="#top" aria-label="Sqiwrl home">
            <span className="brand__mark" aria-hidden="true">
                <span></span>
                <span></span>
            </span>
            <span className="brand__word">Sqiwrl</span>
            <span className="brand__badge">macOS</span>
        </a>;
}

def MiniNode(title: str, meta: str, kind: str, position: str) -> JsxElement {
    return
        <div className={"mini-node mini-node--" + kind + " " + position}>
            <span className="mini-node__port mini-node__port--in"></span>
            <span className="mini-node__icon" aria-hidden="true"></span>
            <span><strong>{title}</strong><small>{meta}</small></span>
            <span className="mini-node__port mini-node__port--out"></span>
        </div>;
}

def WorkflowNode(label: str, title: str, detail: str, kind: str) -> JsxElement {
    return
        <article className={"workflow-node workflow-node--" + kind}>
            <div className="workflow-node__head">
                <span className="workflow-node__icon" aria-hidden="true"></span>
                <span>{label}</span>
                <span className="workflow-node__menu" aria-hidden="true">•••</span>
            </div>
            <strong>{title}</strong>
            <small>{detail}</small>
            <span className="workflow-node__port workflow-node__port--in"></span>
            <span className="workflow-node__port workflow-node__port--out"></span>
        </article>;
}

def FooterDisclosure(title: str, body: str) -> JsxElement {
    return
        <details className="footer-disclosure">
            <summary>{title}<span aria-hidden="true">+</span></summary>
            <p>{body}</p>
        </details>;
}

cl def:pub app -> JsxElement {
    has prompt: str = "Summarize unread emails and save the action items to Apple Notes",
        is_compiling: bool = False,
        is_ready: bool = True,
        show_review: bool = False,
        view_mode: str = "canvas";

    async def compile_prompt {
        is_compiling = True;
        is_ready = False;
        show_review = False;
        view_mode = "canvas";
        window.setTimeout(lambda {
            is_compiling = False;
            is_ready = True;
        }, 1100);
    }

    def choose_prompt(value: str) {
        prompt = value;
        compile_prompt();
    }

    def toggle_review {
        show_review = not show_review;
    }

    studio_class = "studio-shell studio-shell--compiling" if is_compiling else "studio-shell";
    studio_class = studio_class + " studio-shell--ready" if is_ready else studio_class;
    canvas_tab_class = "studio-tab studio-tab--active" if view_mode == "canvas" else "studio-tab";
    code_tab_class = "studio-tab studio-tab--active" if view_mode == "code" else "studio-tab";
    status_label = "Compiling Jac graph…" if is_compiling else ("5 nodes · 4 edges" if is_ready else "Waiting for intent");

    return
        <div className="page" id="top">
            <a className="skip-link" href="#workbench">Skip to product preview</a>

            <header className="site-header">
                <BrandMark />
                <nav aria-label="Primary navigation">
                    <a href="#workbench">Product</a>
                    <a href="#how">How it works</a>
                    <a href="#boundaries">Boundaries</a>
                    <a className="nav-cta" href="#workbench">Open the preview <span aria-hidden="true">↘</span></a>
                </nav>
            </header>

            <main>
                <section className="hero" aria-labelledby="hero-title">
                    <div className="hero__copy">
                        <p className="eyebrow"><span></span> Visual automation for macOS · built with Jac</p>
                        <h1 id="hero-title">Tell your Mac<br /><em>what happens next.</em></h1>
                        <p className="hero__lede">Sqiwrl turns a plain-English routine into a visual workflow and inspectable Jac code—before it reaches Notes, Finder, Mail, or an MCP tool.</p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#workbench">Build a sample <span aria-hidden="true">↘</span></a>
                            <a className="text-link" href="#how">See the loop <span aria-hidden="true">→</span></a>
                        </div>
                        <div className="hero__proof" aria-label="Product attributes">
                            <span><strong>01</strong> Prompt it</span>
                            <span><strong>02</strong> Inspect it</span>
                            <span><strong>03</strong> Run with permission</span>
                        </div>
                    </div>

                    <div className="app-preview" aria-label="Illustration of the Sqiwrl desktop canvas">
                        <div className="app-preview__bar">
                            <span className="traffic-lights" aria-hidden="true"><span></span><span></span><span></span></span>
                            <span>Sqiwrl / Inbox to Notes</span>
                            <span className="local-chip">LOCAL DRAFT</span>
                        </div>
                        <div className="app-preview__body">
                            <aside className="app-preview__rail" aria-hidden="true">
                                <span className="rail-logo">SQ</span>
                                <span className="rail-item rail-item--active">✦</span>
                                <span className="rail-item">⌁</span>
                                <span className="rail-item">⌘</span>
                                <span className="rail-item">J</span>
                            </aside>
                            <div className="app-preview__canvas">
                                <div className="canvas-prompt"><span>✦</span><p>When an email arrives, summarize the action items and save them to Notes.</p></div>
                                <svg className="mini-routes" viewBox="0 0 640 360" preserveAspectRatio="none" aria-hidden="true">
                                    <path d="M142 124 C205 124 200 200 264 200" />
                                    <path d="M370 200 C424 200 419 124 474 124" />
                                    <path d="M370 200 C424 200 419 280 474 280" />
                                </svg>
                                <MiniNode title="New email" meta="SOURCE" kind="source" position="mini-node--one" />
                                <MiniNode title="Find actions" meta="JAC WALKER" kind="ai" position="mini-node--two" />
                                <MiniNode title="Apple Notes" meta="MAC APP" kind="mac" position="mini-node--three" />
                                <MiniNode title="Notify me" meta="OUTPUT" kind="output" position="mini-node--four" />
                                <div className="canvas-zoom" aria-hidden="true">−&nbsp;&nbsp; 84% &nbsp;&nbsp;+</div>
                            </div>
                            <aside className="app-preview__inspector">
                                <span className="inspector-kicker">SELECTED NODE</span>
                                <strong>Find actions</strong>
                                <p>Extract decisions, owners, and due dates.</p>
                                <div><span>Model</span><strong>Jac AI</strong></div>
                                <div><span>Output</span><strong>action_items</strong></div>
                                <span className="inspector-action">View Jac code</span>
                            </aside>
                        </div>
                    </div>
                </section>

                <section className="marquee" aria-label="Sqiwrl capabilities">
                    <div><span>PLAIN ENGLISH</span><span className="marquee-arrow">→</span><span>VISUAL BLOCKS</span><span className="marquee-arrow">→</span><span>JAC GRAPH</span><span className="marquee-arrow">→</span><span>MAC ACTIONS</span><span className="marquee-arrow">→</span><span>VISIBLE TRACE</span></div>
                </section>

                <section className="workbench" id="workbench" aria-labelledby="workbench-title">
                    <div className="section-heading">
                        <div><p className="section-kicker">The product, in miniature</p><h2 id="workbench-title">From sentence to system.</h2></div>
                        <p>Try a prompt, inspect the graph, then flip open the Jac it represents. Nothing here touches your Mac.</p>
                    </div>

                    <div className={studio_class}>
                        <div className="studio-topbar">
                            <div className="studio-tabs" role="tablist" aria-label="Workflow preview mode">
                                <button type="button" className={canvas_tab_class} onClick={lambda { view_mode = "canvas"; }} aria-pressed={view_mode == "canvas"}><span>⌁</span> Workflow</button>
                                <button type="button" className={code_tab_class} onClick={lambda { view_mode = "code"; }} aria-pressed={view_mode == "code"}><span>J</span> Jac code</button>
                            </div>
                            <div className="studio-status"><span className="status-dot"></span>{status_label}</div>
                        </div>

                        <div className="prompt-builder">
                            <div className="prompt-builder__label"><span>AI BUILDER</span><span>INTERACTIVE MODEL</span></div>
                            <div className="prompt-builder__input">
                                <span className="prompt-spark">✦</span>
                                <input
                                    aria-label="Describe a macOS workflow"
                                    value={prompt}
                                    onChange={lambda (e: ChangeEvent) { prompt = e.target.value; }}
                                    onKeyDown={lambda (e: KeyboardEvent) { if e.key == "Enter" { compile_prompt(); } }}
                                />
                                <button type="button" onClick={compile_prompt} disabled={is_compiling}>
                                    {"Building…" if is_compiling else "Build workflow"}<span aria-hidden="true">↗</span>
                                </button>
                            </div>
                            <div className="prompt-presets" aria-label="Example workflow prompts">
                                <button type="button" onClick={lambda { choose_prompt("Summarize unread emails and save the action items to Apple Notes"); }}>Inbox → Notes</button>
                                <button type="button" onClick={lambda { choose_prompt("Organize new Downloads by file type and write a short report"); }}>Downloads → folders</button>
                                <button type="button" onClick={lambda { choose_prompt("Fetch a page every morning, summarize it, and send a Mac notification"); }}>Web → briefing</button>
                            </div>
                        </div>

                        {<div className="studio-canvas" role="tabpanel">
                            <svg className="workflow-routes" viewBox="0 0 1120 240" preserveAspectRatio="none" aria-hidden="true">
                                <path className="workflow-routes__base" d="M126 120 H994" />
                                <path className="workflow-routes__flow" d="M126 120 H994" />
                            </svg>
                            <div className="workflow-nodes">
                                <WorkflowNode label="SOURCE" title="Unread email" detail="Mail event" kind="source" />
                                <WorkflowNode label="JAC AI" title="Find actions" detail="Typed transform" kind="ai" />
                                <WorkflowNode label="REVIEW" title="Confirm write" detail="Permission gate" kind="logic" />
                                <WorkflowNode label="MAC APP" title="Apple Notes" detail="Create note" kind="mac" />
                                <WorkflowNode label="OUTPUT" title="Notify me" detail="Visible result" kind="output" />
                            </div>
                            {<div className="review-dock" role="status">
                                <div><span>!</span><p><small>PERMISSION PREVIEW</small><strong>Create “Inbox actions” in Apple Notes?</strong></p></div>
                                <button type="button" onClick={toggle_review}>Close preview</button>
                            </div> if show_review else <div className="run-dock"><span>This model stops before the write.</span><button type="button" onClick={toggle_review} disabled={is_compiling}>Review run <span aria-hidden="true">→</span></button></div>}
                        </div> if view_mode == "canvas" else
                        <div className="code-panel" role="tabpanel" aria-label="Illustrative Jac source">
                            <div className="code-panel__gutter" aria-hidden="true">01<br />02<br />03<br />04<br />05<br />06<br />07<br />08<br />09<br />10<br />11<br />12</div>
                            <pre><code><span className="code-comment"># Generated workflow preview</span><br /><span className="code-keyword">node</span> InboxEvent {'{'}<br />&nbsp;&nbsp;<span className="code-keyword">has</span> subject: str;<br />{'}'}<br /><br /><span className="code-keyword">walker</span> BuildActionNote {'{'}<br />&nbsp;&nbsp;<span className="code-keyword">can</span> extract_actions<br />&nbsp;&nbsp;&nbsp;&nbsp;with InboxEvent entry {'{'}<br />&nbsp;&nbsp;&nbsp;&nbsp;<span className="code-call">visit</span> [--&gt;];<br />&nbsp;&nbsp;{'}'}<br />{'}'}</code></pre>
                            <div className="code-panel__note"><span>JAC GRAPH</span><p>The canvas stays readable. The generated source stays inspectable.</p></div>
                        </div>}
                    </div>
                    <p className="model-note"><span>Preview boundary</span> This interaction compiles only the page animation. It does not read email, write notes, call MCP tools, or run Jac.</p>
                </section>

                <section className="how" id="how" aria-labelledby="how-title">
                    <div className="how__title"><p className="section-kicker">The Sqiwrl loop</p><h2 id="how-title">No black box.<br /><em>Just a graph.</em></h2></div>
                    <div className="steps">
                        <article><span>01 / DESCRIBE</span><h3>Say the routine plainly.</h3><p>Start with the outcome: watch a source, make a decision, move something, or leave a useful result.</p></article>
                        <article><span>02 / INSPECT</span><h3>See every handoff.</h3><p>Triggers, Jac transforms, Mac apps, MCP tools, conditions, and outputs stay visible as connected blocks.</p></article>
                        <article><span>03 / RUN</span><h3>Cross the boundary on purpose.</h3><p>Review the workflow and the requested Mac permission before a privileged action can proceed.</p></article>
                    </div>
                </section>

                <section className="boundaries" id="boundaries" aria-labelledby="boundaries-title">
                    <div className="boundaries__copy">
                        <p className="section-kicker">Native where it matters</p>
                        <h2 id="boundaries-title">The canvas is friendly.<br /><em>The boundary is serious.</em></h2>
                        <p>Sqiwrl’s product model keeps workflow logic in Jac and uses a desktop shell for the operating-system edge. The page does not pretend those edges are available in a browser.</p>
                        <a className="text-link" href="#workbench">Inspect the model <span aria-hidden="true">↑</span></a>
                    </div>
                    <div className="boundary-ledger">
                        <div className="ledger-head"><span>CAPABILITY MAP</span><span>PRODUCT DIRECTION</span></div>
                        <div className="ledger-row"><span className="ledger-icon ledger-icon--violet">⌁</span><p><strong>Workflow graph</strong><small>Jac nodes + walkers</small></p><em>Inspectable</em></div>
                        <div className="ledger-row"><span className="ledger-icon ledger-icon--cyan">⌘</span><p><strong>Mac actions</strong><small>Tauri native boundary</small></p><em>Permission-gated</em></div>
                        <div className="ledger-row"><span className="ledger-icon ledger-icon--green">↗</span><p><strong>MCP tools</strong><small>stdio / HTTP bridge</small></p><em>Configured only</em></div>
                        <div className="ledger-row"><span className="ledger-icon ledger-icon--orange">!</span><p><strong>Preview page</strong><small>No live connectors</small></p><em>Model</em></div>
                    </div>
                </section>
            </main>

            <footer className="site-footer">
                <div className="site-footer__top">
                    <div><BrandMark /><p>Plain English in. Visible Jac workflow out.</p></div>
                    <div className="footer-links"><a href="#workbench">Product preview ↑</a><a href="#boundaries">Boundaries ↑</a></div>
                </div>
                <div className="footer-disclosures">
                    <FooterDisclosure title="Preview status" body="Sqiwrl is evolving. This landing page demonstrates the product model; it is not a report that every connector, permission, or workflow is available in the current desktop build." />
                    <FooterDisclosure title="Privacy" body="This page has no account system and does not connect to your Mail, Notes, Finder, Calendar, local files, or MCP servers." />
                    <FooterDisclosure title="Safe use" body="Inspect generated workflows, configured tools, requested permissions, and proposed actions before running desktop automation." />
                </div>
                <div className="site-footer__bottom"><span>© 2026 Sqiwrl</span><span>Built for the space between intent and action.</span></div>
            </footer>
        </div>;
}
