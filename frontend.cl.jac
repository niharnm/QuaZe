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

def LiveWorkflowStage -> JsxElement {
    return
        <section className="live-stage" id="demo" aria-labelledby="demo-title">
            <header className="live-stage__header">
                <div>
                    <span className="status-light" aria-hidden="true"></span>
                    <p id="demo-title">Tomorrow Brief / animated product model</p>
                </div>
                <span className="stage-mode">
                    <span>ANIMATED EXAMPLE</span>
                    Product model
                </span>
            </header>

            <div className="live-stage__body">
                <div className="workflow-canvas">
                    <div className="prompt-composer">
                        <span className="prompt-composer__mark">QZ</span>
                        <p>
                            Prepare me for tomorrow's meetings. Use my dedicated
                            demo sources and ask before saving.
                            <span className="typing-caret" aria-hidden="true"></span>
                        </p>
                        <span className="compile-pill">
                            Build workflow
                            <span aria-hidden="true">↗</span>
                        </span>
                    </div>

                    <div
                        className="graph-board"
                        aria-label="Animated seven-step meeting brief demo workflow"
                    >
                        <div className="graph-route" aria-hidden="true">
                            <span></span>
                        </div>

                        <div className="graph-node graph-node--1">
                            <span className="graph-node__icon">▶</span>
                            <small>01 / Trigger</small>
                            <strong>Run Now</strong>
                            <em>Ready</em>
                        </div>
                        <div className="graph-node graph-node--2">
                            <span className="graph-node__icon">C</span>
                            <small>02 / Calendar</small>
                            <strong>Read Calendar</strong>
                            <em>Read only</em>
                        </div>
                        <div className="graph-node graph-node--3">
                            <span className="graph-node__icon">V</span>
                            <small>03 / Demo vault</small>
                            <strong>Search Vault</strong>
                            <em>Path scoped</em>
                        </div>
                        <div className="graph-node graph-node--4">
                            <span className="graph-node__icon">✦</span>
                            <small>04 / Agent</small>
                            <strong>Draft Brief</strong>
                            <em>Cited</em>
                        </div>
                        <div className="graph-node graph-node--5 graph-node--approval">
                            <span className="graph-node__icon">!</span>
                            <small>05 / Human gate</small>
                            <strong>Approval</strong>
                            <em>Required</em>
                        </div>
                        <div className="graph-node graph-node--6">
                            <span className="graph-node__icon">S</span>
                            <small>06 / Output</small>
                            <strong>Save Brief</strong>
                            <em>After approval</em>
                        </div>
                        <div className="graph-node graph-node--7">
                            <span className="graph-node__icon">↗</span>
                            <small>07 / Result</small>
                            <strong>Open Result</strong>
                            <em>Final step</em>
                        </div>
                    </div>

                    <div className="canvas-key">
                        <span><span className="key-dot key-dot--violet"></span>Workflow block</span>
                        <span><span className="key-dot key-dot--coral"></span>Human decision</span>
                        <span><span className="key-dot key-dot--mint"></span>Bounded action</span>
                    </div>
                </div>

                <aside className="trace-panel" aria-label="Animated example of the intended run trace">
                    <div className="trace-panel__header">
                        <div>
                            <span className="trace-icon" aria-hidden="true">⌁</span>
                            <p>
                                <small>INTENDED TRACE</small>
                                <strong>Example sequence</strong>
                            </p>
                        </div>
                        <span className="trace-live">Example</span>
                    </div>

                    <div className="trace-events">
                        <div className="trace-event trace-event--1">
                            <span>STEP 02</span>
                            <p><strong>Calendar read</strong><small>Example / dedicated demo calendar</small></p>
                            <em>Model</em>
                        </div>
                        <div className="trace-event trace-event--2">
                            <span>STEP 03</span>
                            <p><strong>Vault search</strong><small>Example / contained demo path</small></p>
                            <em>Model</em>
                        </div>
                        <div className="trace-event trace-event--3">
                            <span>STEP 04</span>
                            <p><strong>Draft created</strong><small>Example / evidence attached</small></p>
                            <em>Model</em>
                        </div>
                        <div className="trace-event trace-event--4 trace-event--waiting">
                            <span>STEP 05</span>
                            <p><strong>Save paused</strong><small>Waiting for you</small></p>
                            <em>Model</em>
                        </div>
                    </div>

                    <div className="approval-dock">
                        <span className="approval-dock__pulse" aria-hidden="true">!</span>
                        <p>
                            <small>HUMAN CHECKPOINT</small>
                            <strong>Save Tomorrow Brief.md?</strong>
                        </p>
                        <span className="approval-dock__action">Review</span>
                    </div>
                </aside>
            </div>

            <footer className="live-stage__footer">
                <p>
                    <span className="footer-check">i</span>
                    Animated product model — not a connected run
                </p>
                <p>Illustrated flow: 7 nodes · 6 edges · check the canonical product for availability</p>
            </footer>
        </section>;
}

def TermsPolicy -> JsxElement {
    return
        <article className="policy policy--wide" id="terms">
            <header className="policy__header">
                <p className="policy__number">01</p>
                <div>
                    <p className="label">Legal</p>
                    <h3>Terms of Use</h3>
                    <p>Effective July 26, 2026</p>
                </div>
            </header>
            <div className="policy__body">
                <section>
                    <h4>Agreement</h4>
                    <p>
                        These Terms govern your access to the QuaZe website,
                        software, and related services. By using QuaZe, you agree
                        to these Terms. If you use QuaZe for an organization, you
                        confirm that you can bind that organization.
                    </p>
                </section>
                <section>
                    <h4>Who may use QuaZe</h4>
                    <p>
                        You must be at least 13 years old and legally able to
                        accept these Terms. If local law requires parental or
                        guardian consent, you may use QuaZe only with that consent.
                        QuaZe is not directed to children under 13.
                    </p>
                </section>
                <section>
                    <h4>Preview software</h4>
                    <p>
                        QuaZe is evolving and features may change, fail, or be
                        withdrawn. The meeting-brief workflow and animated
                        interface on this page explain the product model; they
                        are not a live capability report. The canonical product
                        and its release materials determine which workflows,
                        connectors, validations, approvals, and run features are
                        currently available.
                    </p>
                </section>
                <section>
                    <h4>Your responsibilities</h4>
                    <p>
                        You are responsible for your prompts, configured sources,
                        approvals, outputs, and compliance with applicable law.
                        Review every generated workflow, validation result,
                        source, and proposed action before you run or approve it.
                        Do not rely on QuaZe for emergency, medical, legal,
                        financial, employment, or other high-impact decisions.
                    </p>
                </section>
                <section>
                    <h4>Your content</h4>
                    <p>
                        You retain rights you already hold in content you provide.
                        You give QuaZe only the limited permission needed to
                        process that content at your direction. Subject to law
                        and third-party rights, you may use outputs you create.
                        You represent that you have permission to provide and
                        process your configured data.
                    </p>
                </section>
                <section>
                    <h4>QuaZe software</h4>
                    <p>
                        QuaZe and its original design, software, and branding are
                        protected by applicable intellectual-property laws.
                        These Terms give you a limited, revocable,
                        non-transferable right to use the public preview as
                        intended. They do not transfer ownership of QuaZe.
                    </p>
                </section>
                <section>
                    <h4>Third-party services</h4>
                    <p>
                        Optional model providers, operating-system services,
                        connectors, repositories, and hosting providers have
                        their own terms and privacy practices. QuaZe is not
                        responsible for third-party services. Enable one only
                        after reviewing its terms and data handling.
                    </p>
                </section>
                <section>
                    <h4>Disclaimers</h4>
                    <p>
                        To the fullest extent permitted by law, QuaZe is provided
                        “as is” and “as available,” without warranties of
                        accuracy, availability, fitness for a particular purpose,
                        non-infringement, or error-free operation. Nothing in
                        these Terms limits rights that cannot legally be waived.
                    </p>
                </section>
                <section>
                    <h4>Limitation of liability</h4>
                    <p>
                        To the fullest extent permitted by law, QuaZe and its
                        contributors will not be liable for indirect, incidental,
                        special, consequential, exemplary, or lost-profit
                        damages. Total liability for claims relating to QuaZe
                        will not exceed the greater of USD $100 or the amount you
                        paid for QuaZe during the 12 months before the claim.
                    </p>
                </section>
                <section>
                    <h4>Suspension and termination</h4>
                    <p>
                        You may stop using QuaZe at any time. Access may be
                        suspended or terminated when reasonably necessary to
                        protect users, comply with law, investigate misuse, or
                        secure the service. Provisions that by their nature
                        should survive termination will survive.
                    </p>
                </section>
                <section>
                    <h4>Law and changes</h4>
                    <p>
                        California law governs these Terms, excluding its
                        conflict-of-law rules, except where your local consumer
                        law requires otherwise. Material changes will be posted
                        with a new effective date. Continued use after a change
                        means you accept the updated Terms.
                    </p>
                </section>
            </div>
        </article>;
}

def PrivacyPolicy -> JsxElement {
    return
        <article className="policy policy--wide" id="privacy">
            <header className="policy__header">
                <p className="policy__number">02</p>
                <div>
                    <p className="label">Data</p>
                    <h3>Privacy Policy</h3>
                    <p>Effective July 26, 2026</p>
                </div>
            </header>
            <div className="policy__body">
                <section>
                    <h4>Scope</h4>
                    <p>
                        This Policy explains how the current QuaZe public
                        marketing website handles information. Product-runtime
                        data practices belong to the canonical product and its
                        in-product disclosures. This Policy does not replace the
                        privacy policies of services you independently configure.
                    </p>
                </section>
                <section>
                    <h4>Marketing website</h4>
                    <p>
                        The current website code has no account system, payment
                        form, advertising tracker, analytics SDK, newsletter
                        form, or QuaZe-set cookie. The hosting provider may
                        process ordinary request and security logs such as IP
                        address, device or browser information, timestamps, and
                        requested URLs to deliver and protect the site.
                    </p>
                </section>
                <section>
                    <h4>Local workflow data</h4>
                    <p>
                        This marketing page does not collect or store workflow
                        prompts, definitions, run state, approvals, evidence, or
                        artifacts. If you use the canonical product, review its
                        current disclosures and the settings of every service
                        you configure before providing data.
                    </p>
                </section>
                <section>
                    <h4>Optional providers and connectors</h4>
                    <p>
                        This marketing page does not call a model provider,
                        Calendar, vault, or workflow connector. Product
                        connectors may process data when you intentionally
                        configure and use them. Review the canonical product's
                        mode labels and the selected provider's policy before
                        enabling a connector.
                    </p>
                </section>
                <section>
                    <h4>How information is used</h4>
                    <p>
                        Information handled by this page is used to deliver and
                        secure the website, diagnose failures, and comply with
                        law. QuaZe does not sell personal information or share it
                        for cross-context behavioral advertising. Product-runtime
                        uses must be documented by the canonical product.
                    </p>
                </section>
                <section>
                    <h4>Retention and deletion</h4>
                    <p>
                        This page does not create local workflow data or
                        artifacts. Hosting logs and independently configured
                        providers follow their own retention settings. Deleting
                        local product data does not automatically delete a copy
                        already sent to a provider you configured.
                    </p>
                </section>
                <section>
                    <h4>Security</h4>
                    <p>
                        No system is perfectly secure. This marketing page has
                        no credential or workflow-input form. In the canonical
                        product, do not enter secrets, API keys, credentials, or
                        sensitive personal information into workflow text.
                        Follow its current credential and connector guidance.
                    </p>
                </section>
                <section>
                    <h4>Your choices and rights</h4>
                    <p>
                        Depending on where you live, you may have rights to know,
                        access, correct, delete, restrict, object to, or receive
                        a portable copy of personal information, and to withdraw
                        consent. QuaZe will not discriminate against you for
                        making a valid privacy request. Because the current
                        preview has no accounts, QuaZe may need enough
                        information to verify and locate a request.
                    </p>
                </section>
                <section>
                    <h4>Children and international use</h4>
                    <p>
                        QuaZe is not directed to children under 13 and does not
                        knowingly collect their personal information. If you use
                        QuaZe outside the United States, information processed by
                        a provider you configure may be transferred under that
                        provider's safeguards and policy.
                    </p>
                </section>
                <section>
                    <h4>Policy changes</h4>
                    <p>
                        This Policy will be updated before materially different
                        collection or sharing begins. The effective date at the
                        top identifies the current version.
                    </p>
                </section>
            </div>
        </article>;
}

def UsePolicy -> JsxElement {
    return
        <article className="policy" id="acceptable-use">
            <header className="policy__header">
                <p className="policy__number">03</p>
                <div>
                    <p className="label">Conduct</p>
                    <h3>Acceptable Use</h3>
                </div>
            </header>
            <div className="policy__body">
                <p>Do not use QuaZe to:</p>
                <ul>
                    <li>break the law, facilitate harm, or violate another person's rights;</li>
                    <li>access data, accounts, calendars, vaults, or systems without permission;</li>
                    <li>create malware, steal credentials, or execute arbitrary shell commands;</li>
                    <li>bypass connector scopes, validation rules, rate limits, or approval gates;</li>
                    <li>make unsupervised high-impact decisions about people;</li>
                    <li>misrepresent fixtures, fallbacks, generated content, or unavailable connectors as live facts;</li>
                    <li>disrupt, probe, reverse engineer, or overload the service except as law expressly permits.</li>
                </ul>
                <p>
                    QuaZe may restrict abusive use and cooperate with lawful
                    requests. Security research should avoid personal data,
                    service disruption, and public disclosure before a
                    reasonable remediation period.
                </p>
            </div>
        </article>;
}

def AiPolicy -> JsxElement {
    return
        <article className="policy" id="ai-notice">
            <header className="policy__header">
                <p className="policy__number">04</p>
                <div>
                    <p className="label">Trust</p>
                    <h3>AI &amp; Security Notice</h3>
                </div>
            </header>
            <div className="policy__body">
                <p>
                    Generated workflows and drafts can be incomplete or wrong.
                    Treat validation, source evidence, and approval as review
                    points—not guarantees—and verify current behavior in the
                    canonical product.
                </p>
                <ul>
                    <li>The animated stage is a product illustration, not a connected run.</li>
                    <li>Meeting preparation is the first controlled template shown here, not QuaZe's product category.</li>
                    <li>This marketing route does not establish model, connector, validation, execution, or persistence availability.</li>
                    <li>The canonical product must distinguish fixture, fallback, unavailable, and live behavior in-product.</li>
                    <li>Do not use generated output for unsupervised high-impact decisions.</li>
                </ul>
                <p>
                    Report a suspected vulnerability privately through a contact
                    method on the official project owner's GitHub profile. Do
                    not place secrets or exploit details in a public issue.
                </p>
            </div>
        </article>;
}

def AccessibilityPolicy -> JsxElement {
    return
        <article className="policy" id="accessibility">
            <header className="policy__header">
                <p className="policy__number">05</p>
                <div>
                    <p className="label">Access</p>
                    <h3>Accessibility</h3>
                </div>
            </header>
            <div className="policy__body">
                <p>
                    QuaZe aims to be usable with a keyboard, screen zoom,
                    readable contrast, visible focus, semantic page structure,
                    and reduced-motion preferences.
                </p>
                <p>
                    The public preview has not completed an independent
                    assistive-technology or formal WCAG conformance audit, so
                    this statement does not claim certified conformance. If you
                    encounter a barrier, use a contact method on the official
                    project owner's GitHub profile and describe the page,
                    browser, assistive technology, and problem.
                </p>
            </div>
        </article>;
}

def:pub app -> JsxElement {
    return
        <div className="page" id="top">
            <a className="skip-link" href="#main">Skip to content</a>

            <header className="site-header">
                <BrandMark />
                <nav aria-label="Primary navigation">
                    <a href="#product">How it works</a>
                    <a href="#current">What runs</a>
                    <a href="#trust">Trust</a>
                    <a href="#legal">Legal</a>
                    <a className="nav-cta" href="#demo">Explore the model</a>
                </nav>
            </header>

            <main id="main">
                <section className="hero">
                    <div className="hero-glow hero-glow--one" aria-hidden="true"></div>
                    <div className="hero-glow hero-glow--two" aria-hidden="true"></div>
                    <div className="hero__copy">
                        <p className="eyebrow">
                            <span aria-hidden="true">✦</span>
                            Prompt-first workflow builder
                        </p>
                        <h1>
                            Build the agent.
                            <span>Keep the controls.</span>
                        </h1>
                        <p className="hero__lede">
                            QuaZe is a prompt-first agentic workflow builder for
                            non-technical users. Explore how it makes the plan,
                            human decisions, and resulting trace visible without
                            mistaking this animation for a connected run.
                        </p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#demo">
                                Explore the animated model
                                <span aria-hidden="true">↓</span>
                            </a>
                            <a className="button button--quiet" href="#current">
                                Inspect the first template
                            </a>
                        </div>
                        <div className="availability-note">
                            <span><span className="availability-dot" aria-hidden="true"></span>Public preview</span>
                            <p>
                                Meeting prep is the first controlled template
                                shown here, not QuaZe's product category.
                                Capability status belongs to the canonical app,
                                not this marketing animation.
                            </p>
                        </div>
                    </div>

                    <div className="hero__stage">
                        <div className="floating-note floating-note--plan" aria-hidden="true">
                            <span>01</span>
                            <p><small>MODEL</small>Intended editable plan</p>
                        </div>
                        <div className="floating-note floating-note--proof" aria-hidden="true">
                            <span>07</span>
                            <p><small>MODEL</small>Intended visible trace</p>
                        </div>
                        <LiveWorkflowStage />
                    </div>
                </section>

                <section className="motion-rail" aria-label="QuaZe workflow stages">
                    <div className="motion-rail__track">
                        <span>Prompt</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Graph</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Validate</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Approve</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Run</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Trace</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Prompt</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Graph</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Validate</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Approve</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Run</span><span className="rail-star" aria-hidden="true">✦</span>
                        <span>Trace</span><span className="rail-star" aria-hidden="true">✦</span>
                    </div>
                </section>

                <section className="process-section section-reveal" id="product">
                    <div className="section-intro">
                        <p className="label">Animated product model</p>
                        <h2>From sentence to accountable workflow.</h2>
                        <p>
                            Most agent builders show the input and the answer.
                            QuaZe is designed to make the plan between them
                            legible, editable, and stoppable.
                        </p>
                    </div>

                    <div className="process-grid">
                        <article className="process-card process-card--prompt">
                            <div className="process-card__top">
                                <span>01</span>
                                <p className="label">Describe</p>
                            </div>
                            <h3>Start with the outcome, not a blank canvas.</h3>
                            <p>
                                The product model turns plain language into named
                                blocks with visible inputs, outputs, order, and
                                permissions.
                            </p>
                            <div className="prompt-visual" aria-hidden="true">
                                <div>
                                    <span className="prompt-avatar">QZ</span>
                                    <p>Gather context, draft the result, ask before saving.</p>
                                </div>
                                <div className="prompt-visual__result">
                                    <span>Retrieve</span>
                                    <span className="prompt-arrow" aria-hidden="true">→</span>
                                    <span>Draft</span>
                                    <span className="prompt-arrow" aria-hidden="true">→</span>
                                    <span>Approve</span>
                                </div>
                            </div>
                        </article>

                        <article className="process-card process-card--validate">
                            <div className="process-card__top">
                                <span>02</span>
                                <p className="label">Validate</p>
                            </div>
                            <h3>Catch the unsafe plan before it can run.</h3>
                            <p>
                                The illustration shows validation surfacing
                                cycles, missing inputs, unavailable connectors,
                                unsupported blocks, and unapproved writes before
                                a run.
                            </p>
                            <div className="checks-visual" aria-hidden="true">
                                <div><span>1</span><p>Inputs resolved</p><em>Rule</em></div>
                                <div><span>2</span><p>Connectors bounded</p><em>Rule</em></div>
                                <div><span>3</span><p>Approval before write</p><em>Rule</em></div>
                            </div>
                        </article>

                        <article className="process-card process-card--control">
                            <div className="process-card__top">
                                <span>03</span>
                                <p className="label">Approve &amp; trace</p>
                            </div>
                            <h3>Pause the action. Preserve the evidence.</h3>
                            <p>
                                The model places a human decision before a
                                sensitive write and keeps evidence visually
                                attached to the result.
                            </p>
                            <div className="gate-visual" aria-hidden="true">
                                <div className="gate-visual__line">
                                    <span className="gate-node">Draft</span>
                                    <span className="gate-line"></span>
                                    <span className="gate-node gate-node--pause">!</span>
                                    <span className="gate-line"></span>
                                    <span className="gate-node gate-node--save">Save</span>
                                </div>
                                <p><span>Paused</span>Waiting for your approval</p>
                            </div>
                        </article>
                    </div>
                </section>

                <section className="control-section section-reveal">
                    <div className="control-section__copy">
                        <p className="label label--light">The control loop</p>
                        <h2>The useful part is what happens between prompt and output.</h2>
                        <p>
                            The product experience is organized around a graph,
                            run state, human approval, evidence, and an artifact.
                            This route visualizes those concepts; it does not
                            report their release status.
                        </p>
                        <a href="#current">Inspect the illustrated template <span>→</span></a>
                    </div>

                    <div className="control-stack">
                        <article className="control-card control-card--graph">
                            <div className="control-card__number">01</div>
                            <div>
                                <p className="label">Graph</p>
                                <h3>Every action has a place.</h3>
                                <p>
                                    Blocks and edges reveal order, permissions,
                                    and the exact path to an artifact.
                                </p>
                            </div>
                            <div className="node-cluster" aria-hidden="true">
                                <span className="node-shape"></span>
                                <span className="node-link"></span>
                                <span className="node-shape"></span>
                                <span className="node-link"></span>
                                <span className="node-shape"></span>
                            </div>
                        </article>

                        <article className="control-card control-card--run">
                            <div className="control-card__number">02</div>
                            <div>
                                <p className="label">Persisted run</p>
                                <h3>Pause without losing progress.</h3>
                                <p>
                                    The illustration explains how completed
                                    steps remain visible around an approval pause.
                                </p>
                            </div>
                            <div className="progress-visual" aria-hidden="true">
                                <span></span><span></span><span></span><span></span>
                                <span className="progress-visual__pause">II</span>
                                <span></span><span></span>
                            </div>
                        </article>

                        <article className="control-card control-card--trace">
                            <div className="control-card__number">03</div>
                            <div>
                                <p className="label">Evidence</p>
                                <h3>The model connects the proof.</h3>
                                <p>
                                    Trace events, evidence, and the resulting
                                    artifact stay visually related.
                                </p>
                            </div>
                            <div className="artifact-visual" aria-hidden="true">
                                <span>Tomorrow Brief.md</span>
                                <div>
                                    <span className="artifact-line"></span>
                                    <span className="artifact-line"></span>
                                    <span className="artifact-line"></span>
                                </div>
                                <em>Evidence links in product model</em>
                            </div>
                        </article>
                    </div>
                </section>

                <section className="current-section section-reveal" id="current">
                    <div className="current-section__heading">
                        <p className="label">First controlled template</p>
                        <h2>Meeting prep is the example. QuaZe is the category.</h2>
                        <p>
                            This route uses the seven-step Tomorrow Brief flow to
                            explain QuaZe's visible-control model. It intentionally
                            does not publish a capability ledger; the canonical
                            product and release materials own availability.
                        </p>
                    </div>

                    <div className="current-proof">
                        <article className="current-workflow">
                            <div className="current-workflow__head">
                                <div>
                                    <span className="status-light"></span>
                                    <p><small>WORKFLOW ILLUSTRATION</small><strong>Tomorrow Brief</strong></p>
                                </div>
                                <span>7 blocks / 6 edges</span>
                            </div>

                            <ol className="current-route">
                                <li><span>01</span><p><small>Trigger</small>Run Now</p></li>
                                <li><span>02</span><p><small>Read only</small>Read Calendar</p></li>
                                <li><span>03</span><p><small>Path scoped</small>Search Vault</p></li>
                                <li><span>04</span><p><small>Agent</small>Draft Brief</p></li>
                                <li className="current-route__approval"><span>05</span><p><small>Human gate</small>Approval</p></li>
                                <li><span>06</span><p><small>Bounded write</small>Save Brief</p></li>
                                <li><span>07</span><p><small>Result</small>Open Result</p></li>
                            </ol>

                        </article>

                        <article className="honesty-card">
                            <p className="label">Marketing boundary</p>
                            <h3>The page is not the runtime.</h3>
                            <ul>
                                <li>The animated stage is explanatory, not connected</li>
                                <li>Product availability comes from the canonical app</li>
                                <li>Connector and execution modes must be labeled in-product</li>
                                <li>Meeting prep remains a template, not the category</li>
                                <li>Marketing states cannot substitute for execution evidence</li>
                            </ul>
                            <p>
                                Release claims should change only after they are
                                reconciled with the canonical product.
                            </p>
                        </article>
                    </div>
                </section>

                <section className="safety-section section-reveal" id="trust">
                    <div className="safety-heading">
                        <p className="label">Trust is visible state</p>
                        <h2>Know the plan. Know the boundary.</h2>
                        <p>
                            This marketing system visualizes where safety
                            decisions belong. The canonical product must provide
                            the actual enforcement and evidence.
                        </p>
                    </div>

                    <div className="safety-grid">
                        <article>
                            <span className="safety-icon safety-icon--gate" aria-hidden="true">II</span>
                            <p className="label">Illustrated human gate</p>
                            <h3>Show the decision point.</h3>
                            <p>
                                The Tomorrow Brief illustration places Approval
                                immediately before Save Brief so the intended
                                boundary is visible.
                            </p>
                        </article>
                        <article>
                            <span className="safety-icon safety-icon--scope" aria-hidden="true">⌁</span>
                            <p className="label">Connector boundary</p>
                            <h3>Show the intended scope.</h3>
                            <p>
                                The template labels Calendar as read-only and the
                                demo vault as path-scoped. Verify actual access in
                                the canonical product.
                            </p>
                        </article>
                        <article>
                            <span className="safety-icon safety-icon--mode" aria-hidden="true">◎</span>
                            <p className="label">Honest modes</p>
                            <h3>Fallback is not “live.”</h3>
                            <p>
                                Fixture, unavailable, fallback, and live
                                connector output must remain visibly distinct in
                                the canonical product.
                            </p>
                        </article>
                    </div>

                    <div className="trust-note">
                        <span aria-hidden="true">✦</span>
                        <p>
                            <strong>This route makes no local-versus-hosted inference claim.</strong>
                            The canonical product should surface the actual mode
                            wherever compilation or execution occurs.
                        </p>
                        <a href="#privacy">Read the data boundary →</a>
                    </div>
                </section>

                <section className="closing-section section-reveal">
                    <div className="closing-orbit closing-orbit--one" aria-hidden="true"></div>
                    <div className="closing-orbit closing-orbit--two" aria-hidden="true"></div>
                    <p className="label label--light">The product thesis</p>
                    <h2>
                        Powerful agents need
                        <span>legible control.</span>
                    </h2>
                    <p>
                        QuaZe is building the place where anyone can turn intent
                        into a workflow—and still understand every step.
                    </p>
                    <div className="closing-actions">
                        <a className="button button--light" href="#demo">
                            Explore the product model <span aria-hidden="true">↑</span>
                        </a>
                        <a
                            className="button button--outline"
                            href="https://github.com/niharnm/QuaZe"
                        >
                            View the source
                        </a>
                    </div>
                    <div className="closing-status" aria-hidden="true">
                        <span><span className="status-dot"></span>Prompt</span>
                        <span className="closing-arrow">→</span>
                        <span><span className="status-dot"></span>Graph</span>
                        <span className="closing-arrow">→</span>
                        <span><span className="status-dot"></span>Approval</span>
                        <span className="closing-arrow">→</span>
                        <span><span className="status-dot"></span>Trace</span>
                    </div>
                </section>

                <section className="legal-section" id="legal">
                    <div className="legal-heading">
                        <p className="label">Public launch policies</p>
                        <h2>The fine print, written plainly.</h2>
                        <p>
                            These policies describe the current public preview.
                            Product behavior and legal copy must change together
                            when accounts, analytics, payments, new connectors,
                            or broader execution ship.
                        </p>
                    </div>

                    <nav className="legal-index" aria-label="Legal policies">
                        <a href="#terms"><span>01</span>Terms</a>
                        <a href="#privacy"><span>02</span>Privacy</a>
                        <a href="#acceptable-use"><span>03</span>Acceptable use</a>
                        <a href="#ai-notice"><span>04</span>AI &amp; security</a>
                        <a href="#accessibility"><span>05</span>Accessibility</a>
                    </nav>

                    <div className="policy-grid">
                        <TermsPolicy />
                        <PrivacyPolicy />
                        <UsePolicy />
                        <AiPolicy />
                        <AccessibilityPolicy />
                        <article className="policy policy--contact" id="contact">
                            <header className="policy__header">
                                <p className="policy__number">06</p>
                                <div>
                                    <p className="label">Contact</p>
                                    <h3>Requests &amp; notices</h3>
                                </div>
                            </header>
                            <div className="policy__body">
                                <p>
                                    Use a contact method listed on the official
                                    QuaZe project owner's GitHub profile for
                                    privacy requests, accessibility feedback,
                                    legal notices, and security coordination.
                                    Do not post personal data, credentials, or
                                    vulnerability details in a public issue.
                                </p>
                                <a href="https://github.com/niharnm">
                                    Official project owner profile →
                                </a>
                            </div>
                        </article>
                    </div>
                </section>
            </main>

            <footer className="site-footer">
                <div className="site-footer__brand">
                    <BrandMark />
                    <p>Prompt-first agentic workflows with visible control.</p>
                </div>
                <nav aria-label="Footer navigation">
                    <a href="#terms">Terms</a>
                    <a href="#privacy">Privacy</a>
                    <a href="#acceptable-use">Acceptable use</a>
                    <a href="#accessibility">Accessibility</a>
                    <a href="#contact">Contact</a>
                </nav>
                <div className="site-footer__meta">
                    <p>© 2026 QuaZe</p>
                    <a href="#top">Back to top ↑</a>
                </div>
            </footer>
        </div>;
}
