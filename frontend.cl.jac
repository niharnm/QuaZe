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
        <div className="workflow-preview" id="demo">
            <div className="workflow-preview__bar">
                <div className="window-controls" aria-hidden="true">
                    <span></span><span></span><span></span>
                </div>
                <span>QuaZe / Current proof</span>
                <span className="preview-state">
                    <span className="preview-state__dot"></span>
                    Runnable demo
                </span>
            </div>

            <div className="workflow-preview__prompt">
                <span>Prompt</span>
                <p>
                    “Prepare me for tomorrow's meetings from my dedicated demo
                    calendar and vault. Ask before saving the brief.”
                </p>
                <strong>Compiled →</strong>
            </div>

            <div className="workflow-preview__summary">
                <div>
                    <p className="label label--signal">Current supported workflow</p>
                    <h2>Tomorrow Brief</h2>
                </div>
                <p><strong>7</strong> ordered blocks</p>
            </div>

            <div className="workflow-route" aria-label="Seven-step meeting brief demo workflow">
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
                <span>Fixture and live modes are labeled separately</span>
                <span>7 nodes · 6 edges</span>
            </div>
        </div>;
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
                        QuaZe is an early public preview. Features may change,
                        fail, or be withdrawn. The current build executes only
                        the supported meeting-brief workflow shown on this page.
                        Product direction, examples, and interface concepts are
                        not promises that additional workflows or connectors are
                        available.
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
                        preview handles information. It covers this website and
                        the local-first workflow application. It does not replace
                        the privacy policies of services you independently
                        configure.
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
                        When you run QuaZe locally, prompts, workflow definitions,
                        validation results, run and approval state, evidence, and
                        artifact references may be stored in local Jac data and
                        the local paths you configure. This data stays on the
                        device unless you enable a service that transmits it.
                    </p>
                </section>
                <section>
                    <h4>Optional providers and connectors</h4>
                    <p>
                        Hosted prompt compilation is used only when a deployer
                        configures it. In that mode, prompt or workflow context
                        may be sent to the configured model provider. Connector
                        data is processed only for sources you configure. The
                        current demo is bounded to a dedicated read-only calendar
                        and a path-contained demo vault; fixture, fallback,
                        unavailable, and live modes remain visibly distinct.
                    </p>
                </section>
                <section>
                    <h4>How information is used</h4>
                    <p>
                        Information is used to provide the workflow you request,
                        validate and execute approved steps, preserve a visible
                        trace, secure the service, diagnose failures, and comply
                        with law. QuaZe does not sell personal information or
                        share it for cross-context behavioral advertising.
                    </p>
                </section>
                <section>
                    <h4>Retention and deletion</h4>
                    <p>
                        Local data remains until you remove the relevant QuaZe
                        data or artifacts. Hosting logs and optional providers
                        follow their own retention settings. Deleting a local
                        artifact does not automatically delete a copy already
                        sent to a provider you configured.
                    </p>
                </section>
                <section>
                    <h4>Security</h4>
                    <p>
                        QuaZe uses scoped connectors, explicit validation, and
                        approval gates to reduce risk, but no system is perfectly
                        secure. Do not enter secrets, API keys, credentials, or
                        sensitive personal information into prompts. Configure
                        credentials through the environment, never workflow text.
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
                    Treat validation, source evidence, and approval as required
                    review points—not guarantees.
                </p>
                <ul>
                    <li>Hosted compilation must be configured and is labeled when active.</li>
                    <li>The deterministic demo compiler works without model credentials and is labeled as a fallback.</li>
                    <li>The current execution allowlist contains exactly the seven demo blocks shown above.</li>
                    <li>Calendar is read-only; vault access is path-contained; writes require approval.</li>
                    <li>Workflow input cannot authorize arbitrary shell execution.</li>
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
                    <a href="#product">Product</a>
                    <a href="#current">Current build</a>
                    <a href="#trust">Trust</a>
                    <a href="#legal">Legal</a>
                    <a className="nav-cta" href="#demo">Inspect the demo</a>
                </nav>
            </header>

            <main id="main">
                <section className="hero">
                    <div className="hero__copy">
                        <p className="eyebrow">
                            <span></span>
                            Prompt-first agentic workflows
                        </p>
                        <h1>
                            Say what should happen.
                            <span>See what will happen.</span>
                        </h1>
                        <p className="hero__lede">
                            QuaZe turns a plain-language outcome into an editable
                            workflow you can inspect, validate, approve, run, and
                            audit—without writing code.
                        </p>
                        <div className="hero__actions">
                            <a className="button button--primary" href="#demo">
                                Inspect the current demo <span aria-hidden="true">↘</span>
                            </a>
                            <a className="button button--quiet" href="#current">
                                See what's supported
                            </a>
                        </div>
                        <div className="availability-note">
                            <span>Public preview</span>
                            <p>
                                Today, one bounded meeting-brief template runs
                                end to end. Additional workflow types are product
                                direction, not current capability.
                            </p>
                        </div>
                    </div>

                    <div className="hero__visual">
                        <span className="orbit-tag orbit-tag--graph">
                            <span className="orbit-tag__icon">01</span>
                            Editable graph
                        </span>
                        <span className="orbit-tag orbit-tag--trace">
                            <span className="orbit-tag__icon">07</span>
                            Visible trace
                        </span>
                        <WorkflowPreview />
                    </div>
                </section>

                <section className="proof-strip" aria-label="QuaZe product model">
                    <p>One request becomes</p>
                    <div><strong>01</strong><span>An editable workflow graph</span></div>
                    <div><strong>02</strong><span>A validated, approved run</span></div>
                    <div><strong>03</strong><span>Evidence, trace, and artifact</span></div>
                </section>

                <section className="process-section" id="product">
                    <div className="section-intro">
                        <p className="label">Product</p>
                        <h2>The agent is not a black box.</h2>
                        <p>
                            QuaZe keeps the plan, permissions, run state, and
                            evidence visible. You control the workflow before it
                            controls anything else.
                        </p>
                    </div>

                    <div className="process-list">
                        <article className="process-row">
                            <span className="process-row__index">A</span>
                            <div className="process-row__copy">
                                <p className="label">Describe</p>
                                <h3>Start with the outcome, not a canvas.</h3>
                                <p>
                                    Write the job in plain language. QuaZe
                                    compiles it into named, connected blocks with
                                    inputs, outputs, and permissions you can read.
                                </p>
                            </div>
                            <div className="compile-graphic" aria-hidden="true">
                                <div className="prompt-fragment">
                                    <span>YOUR INTENT</span>
                                    <p>“Gather context, draft the result, and ask before saving.”</p>
                                </div>
                                <strong>→</strong>
                                <div className="mini-blocks">
                                    <span>Retrieve</span>
                                    <span>Draft</span>
                                    <span>Approval</span>
                                </div>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">B</span>
                            <div className="process-row__copy">
                                <p className="label">Inspect</p>
                                <h3>Change the plan before it becomes a run.</h3>
                                <p>
                                    Reorder supported blocks and validate the
                                    graph. Unsupported steps, cycles, missing
                                    inputs, unavailable connectors, and unapproved
                                    writes stop before execution.
                                </p>
                            </div>
                            <div className="validation-card" aria-hidden="true">
                                <span>VALIDATION / QZ</span>
                                <strong>6 checks passed</strong>
                                <small>Write gate directly precedes Save Brief</small>
                            </div>
                        </article>

                        <article className="process-row">
                            <span className="process-row__index">C</span>
                            <div className="process-row__copy">
                                <p className="label">Approve &amp; trace</p>
                                <h3>Pause the action. Preserve the history.</h3>
                                <p>
                                    Sensitive writes stop for approval. The same
                                    persisted run resumes without repeating
                                    completed steps, and its evidence stays linked
                                    to the resulting artifact.
                                </p>
                            </div>
                            <div className="approval-card" aria-hidden="true">
                                <div>
                                    <span>!</span>
                                    <p>
                                        <small>Approval required</small>
                                        <strong>Allow this workflow to save one file?</strong>
                                    </p>
                                </div>
                                <span className="approval-card__button">Review action</span>
                            </div>
                        </article>
                    </div>
                </section>

                <section className="current-section" id="current">
                    <div className="current-section__heading">
                        <p className="label">Current build · 0.1 preview</p>
                        <h2>One workflow proves the whole control loop.</h2>
                        <p>
                            Meeting preparation is the first supported template,
                            not QuaZe's product category. It proves prompt,
                            graph, validation, bounded retrieval, approval,
                            artifact, and trace in one small workflow.
                        </p>
                    </div>

                    <div className="support-grid">
                        <article className="support-card support-card--yes">
                            <p className="label">Runs today</p>
                            <h3>Tomorrow Brief</h3>
                            <ol>
                                <li><span>01</span>Run Now</li>
                                <li><span>02</span>Read Calendar</li>
                                <li><span>03</span>Search Vault</li>
                                <li><span>04</span>Draft Brief</li>
                                <li><span>05</span>Approval</li>
                                <li><span>06</span>Save Brief</li>
                                <li><span>07</span>Open Result</li>
                            </ol>
                        </article>
                        <article className="support-card support-card--not-yet">
                            <p className="label">Not available yet</p>
                            <h3>No pretend integrations.</h3>
                            <ul>
                                <li>Arbitrary workflow generation or execution</li>
                                <li>Unreviewed block or connector types</li>
                                <li>Email, payments, purchasing, or Calendar writes</li>
                                <li>Arbitrary shell commands from workflow input</li>
                                <li>Personal calendars or vaults by default</li>
                                <li>Unlabeled fixture or fallback results</li>
                            </ul>
                            <p>
                                New capabilities ship only with an implemented
                                block, connector, validation rules, and tests.
                            </p>
                        </article>
                    </div>
                </section>

                <section className="safety-section" id="trust">
                    <div className="safety-heading">
                        <p className="label label--signal">Trust is visible state</p>
                        <h2>
                            Know the plan.
                            <span>Know the boundary.</span>
                        </h2>
                    </div>

                    <div className="safety-grid">
                        <article>
                            <span aria-hidden="true">||</span>
                            <h3>Human gate</h3>
                            <p>
                                A write must be directly preceded by Approval.
                                The run pauses before the action, not after it.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">⌁</span>
                            <h3>Bounded connectors</h3>
                            <p>
                                Calendar is read-only and vault access stays
                                inside its configured path in the current demo.
                            </p>
                        </article>
                        <article>
                            <span aria-hidden="true">◎</span>
                            <h3>Honest modes</h3>
                            <p>
                                Fixture, deterministic fallback, unavailable,
                                and live connector behavior are labeled separately.
                            </p>
                        </article>
                    </div>

                    <div className="trust-note">
                        <p>
                            <strong>Local-first is the default direction.</strong>
                            Hosted compilation is optional and must be configured;
                            QuaZe does not call hosted inference “local.”
                        </p>
                        <a href="#privacy">Read the data boundary →</a>
                    </div>
                </section>

                <section className="closing-section">
                    <p className="label">The product thesis</p>
                    <h2>
                        Powerful agents need
                        <span>legible control.</span>
                    </h2>
                    <p>
                        QuaZe is building the place where anyone can turn intent
                        into a workflow—and still understand every step.
                    </p>
                    <div className="closing-actions">
                        <a className="button button--primary" href="#demo">
                            Inspect the current proof <span aria-hidden="true">↑</span>
                        </a>
                        <a
                            className="button button--quiet"
                            href="https://github.com/niharnm/QuaZe"
                        >
                            View the source
                        </a>
                    </div>
                    <div className="closing-route" aria-hidden="true">
                        <span></span><span></span><span></span><span></span>
                        <span></span><span></span><span></span>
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
