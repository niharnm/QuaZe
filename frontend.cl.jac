"""Swirl public landing page."""

import "./styles.css";

def BrandMark -> JsxElement {
    return
        <a className="brand" href="#top" aria-label="Swirl home">
            <span className="brand__mark" aria-hidden="true">
                <span></span><span></span><span></span>
            </span>
            <span>Swirl</span>
        </a>;
}

def FlowNode(index: str, title: str, detail: str, kind: str = "") -> JsxElement {
    return
        <article className={"flow-node " + kind}>
            <div className="flow-node__top">
                <span className="flow-node__index">{index}</span>
                <span className="flow-node__signal" aria-hidden="true"></span>
            </div>
            <strong>{title}</strong>
            <small>{detail}</small>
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
    has prompt: str = "Prepare me for tomorrow's design sync",
        is_compiling: bool = False,
        is_paused: bool = False,
        is_approved: bool = False;

    async def compile_prompt -> None {
        is_compiling = True;
        is_paused = False;
        is_approved = False;
        window.setTimeout(lambda {
            is_compiling = False;
            is_paused = True;
        }, 1250);
    }

    def choose_prompt(value: str) -> None {
        prompt = value;
        compile_prompt();
    }

    def approve -> None {
        is_paused = False;
        is_approved = True;
        window.setTimeout(lambda { is_approved = False; }, 1800);
    }

    prompt_class = "prompt-input prompt-input--compiling" if is_compiling else "prompt-input";
    stage_class = "workflow-stage workflow-stage--compiling" if is_compiling else "workflow-stage";
    stage_class = stage_class + " workflow-stage--paused" if is_paused else stage_class;
    stage_class = stage_class + " workflow-stage--approved" if is_approved else stage_class;
    stage_label = "compiling graph" if is_compiling else ("awaiting approval" if is_paused else ("approved · continuing" if is_approved else "ready to run"));
    run_message = "Compiling your intention into seven bounded steps…" if is_compiling else ("Run complete. Every step is accounted for." if is_approved else "The graph is ready. Hit Compile to see it move.");

    return
        <div className="page" id="top">
            <a className="skip-link" href="#playground">Skip to playground</a>

            <header className="site-header">
                <BrandMark />
                <nav aria-label="Primary navigation">
                    <a href="#why">Why Swirl</a>
                    <a href="#guardrails">Guardrails</a>
                    <a className="nav-cta" href="#playground">Try the model <span aria-hidden="true">↗</span></a>
                </nav>
            </header>

            <main>
                <section className="hero" aria-labelledby="hero-title">
                    <div className="hero__copy">
                        <p className="hero__eyebrow"><span className="eyebrow-dot"></span> A meeting-prep agent for your Mac</p>
                        <h1 id="hero-title"><span className="hero__line"><span>Make the plan</span></span><span className="hero__line"><em>visible.</em></span></h1>
                        <p className="hero__lede">Swirl turns a plain-English intention into an editable workflow, checks the boundaries, then waits for you before anything gets saved.</p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#playground">Build a workflow <span aria-hidden="true">↓</span></a>
                            <a className="text-link" href="#guardrails">See the guardrails <span aria-hidden="true">↘</span></a>
                        </div>
                    </div>
                    <div className="hero__aside" aria-label="Product promise">
                        <p>Intent in.<br /><strong>Evidence out.</strong></p>
                        <span>Local-first · approval-led · traceable</span>
                    </div>
                </section>

                <section className="playground" id="playground" aria-labelledby="playground-title">
                    <div className="playground__intro">
                        <div>
                            <p className="section-kicker">The product, in miniature</p>
                            <h2 id="playground-title">Give it a little intent.</h2>
                        </div>
                        <p className="playground__note">Pick a prompt. Watch the graph compile. Approve the only write.</p>
                    </div>

                    <div className="prompt-lab">
                        <div className="prompt-lab__label"><span className="live-dot"></span> Playground <span>DETERMINISTIC DEMO</span></div>
                        <div className={prompt_class}>
                            <span className="prompt-input__mark">✳</span>
                            <input
                                aria-label="Workflow intention"
                                value={prompt}
                                onChange={lambda (e: any) { prompt = e.target.value; }}
                                onKeyDown={lambda (e: any) { if e.key == "Enter" { compile_prompt(); } }}
                            />
                            <button className="compile-button" onClick={compile_prompt} disabled={is_compiling}>
                                {"Compiling" if is_compiling else "Compile"}<span aria-hidden="true">↗</span>
                            </button>
                        </div>
                        <div className="prompt-presets" aria-label="Example intentions">
                            <button onClick={lambda { choose_prompt("Prepare me for tomorrow's design sync"); }}>Design sync</button>
                            <button onClick={lambda { choose_prompt("Summarize project specs in my Obsidian vault"); }}>Project specs</button>
                            <button onClick={lambda { choose_prompt("Draft a quick agenda for the sync"); }}>Quick agenda</button>
                        </div>
                    </div>

                    <div className={stage_class}>
                        <div className="workflow-stage__top">
                            <div><span className="stage-pulse"></span><strong>Tomorrow Brief</strong><span className="stage-path">/ graph / run-preview</span></div>
                            <span className="stage-state">{stage_label}</span>
                        </div>
                        <div className="graph-window">
                            <svg className="graph-route" viewBox="0 0 1000 120" preserveAspectRatio="none" aria-hidden="true">
                                <path className="graph-route__base" d="M55 60 H945" />
                                <path className="graph-route__pulse" d="M55 60 H945" />
                            </svg>
                            <div className="flow-nodes">
                                <FlowNode index="01" title="Run Now" detail="start" />
                                <FlowNode index="02" title="Read Calendar" detail="read-only" />
                                <FlowNode index="03" title="Search Vault" detail="path-scoped" />
                                <FlowNode index="04" title="Draft Brief" detail="with evidence" />
                                <FlowNode index="05" title="Approval" detail="your call" kind="flow-node--approval" />
                                <FlowNode index="06" title="Save Brief" detail="bounded write" />
                                <FlowNode index="07" title="Open Result" detail="visible trace" />
                            </div>
                        </div>
                        {<div className="approval-dock" role="status">
                            <div className="approval-dock__copy"><span className="approval-dock__mark">!</span><div><small>HUMAN CHECKPOINT</small><strong>Save Tomorrow Brief.md?</strong></div></div>
                            <button className="button button--approval" onClick={approve}>Approve &amp; continue <span aria-hidden="true">↗</span></button>
                        </div> if is_paused else <div className="run-message"><span>{run_message}</span></div>}
                    </div>
                    <p className="playground__caption"><span>Fixture mode</span> This is an interactive product model. It does not access your Calendar or vault.</p>
                </section>

                <section className="why-section" id="why" aria-labelledby="why-title">
                    <div className="why-section__heading"><p className="section-kicker">The useful bit</p><h2 id="why-title">Less magic.<br /><em>More signal.</em></h2></div>
                    <div className="signal-list">
                        <article><span className="signal-mark">↗</span><div><h3>Plans you can edit</h3><p>A prompt becomes a graph you can inspect before the first connector runs.</p></div></article>
                        <article><span className="signal-mark">⌁</span><div><h3>Boundaries you can read</h3><p>Read-only Calendar, path-contained vault, and a write that cannot sneak past approval.</p></div></article>
                        <article><span className="signal-mark">◌</span><div><h3>Evidence you can follow</h3><p>Each completed step leaves a trace, so the final brief never arrives as a black box.</p></div></article>
                    </div>
                </section>

                <section className="guardrails" id="guardrails" aria-labelledby="guardrails-title">
                    <div className="guardrails__copy"><p className="section-kicker">Designed to pause</p><h2 id="guardrails-title">The agent can draft.<br /><em>You decide.</em></h2><p>Swirl stops immediately before the only write in this flow. Approval is a real state, not a decorative badge.</p><a className="text-link text-link--light" href="#playground">Run the tiny demo <span aria-hidden="true">↑</span></a></div>
                    <div className="guardrails__receipt"><div className="receipt-head"><span>RUN RECEIPT</span><span>fixture / 7 steps</span></div><div className="receipt-row receipt-row--done"><span>✓</span><strong>Read Calendar</strong><small>2 meetings</small></div><div className="receipt-row receipt-row--done"><span>✓</span><strong>Search Vault</strong><small>2 notes</small></div><div className="receipt-row receipt-row--done"><span>✓</span><strong>Draft Brief</strong><small>evidence attached</small></div><div className="receipt-row receipt-row--wait"><span>!</span><strong>Approval</strong><small>waiting for you</small></div><div className="receipt-row"><span>·</span><strong>Save Brief</strong><small>blocked</small></div></div>
                </section>
            </main>

            <footer className="site-footer">
                <div className="site-footer__top"><div><BrandMark /><p>Prompt-first workflows with visible control.</p></div><div className="footer-links"><a href="https://github.com/niharnm/Swirl">Source ↗</a><a href="#playground">Playground ↑</a></div></div>
                <div className="footer-disclosures"><FooterDisclosure title="Terms" body="Swirl is preview software. Review every workflow, connector, source, and proposed action before you run or approve it." /><FooterDisclosure title="Privacy" body="This marketing page has no account system, analytics SDK, advertising tracker, workflow-input storage, or Swirl-set cookie." /><FooterDisclosure title="Access & contact" body="For accessibility feedback, privacy requests, or security coordination, use the official project owner's GitHub profile. Do not post secrets or personal data in public issues." /></div>
                <div className="site-footer__bottom"><span>© 2026 Swirl</span><span>Built for the pause between intent and action.</span></div>
            </footer>
        </div>;
}
