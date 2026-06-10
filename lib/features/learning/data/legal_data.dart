import '../domain/models.dart';

class LegalData {
  static const List<LegalModule> modules = [
    // MODULE 1: CONSTITUTIONAL FOUNDATIONS
    LegalModule(
      id: 'm1',
      title: 'Constitutional Foundations',
      description: 'Master the fundamental bedrock of Indian jurisprudence, including essential civil liberties, judicial review, and writ jurisdictions.',
      category: 'Constitutional Law',
      difficulty: ModuleDifficulty.beginner,
      lessons: [
        LegalLesson(
          id: 'm1_l1',
          title: 'Fundamental Rights & Equality',
          subtitle: 'Articles 14, 19, and 21 of the Indian Constitution',
          introduction: 'The Constitution of India is the supreme law of the land. Part III contains the Fundamental Rights, which act as a shield for citizens against arbitrary State action. Among these, the Golden Triangle consisting of Articles 14 (Equality), 19 (Basic Freedoms), and 21 (Life and Liberty) forms the structural core of civil liberties.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Rule of Law & Equality (Article 14)',
              explanation: 'Article 14 guarantees equality before the law and equal protection of the laws. It forbids class legislation but permits reasonable classification based on an intelligible differentia with a rational nexus to the objective.',
              subSectionCode: 'Article 14',
            ),
            CoreConcept(
              conceptName: 'The Six Freedoms (Article 19)',
              explanation: 'Guarantees citizens freedoms of speech, assembly, association, movement, residence, and profession. These are not absolute and are subject to reasonable restrictions under Clause 2 to 6 (e.g., public order, security of the state).',
              subSectionCode: 'Article 19(1)',
            ),
            CoreConcept(
              conceptName: 'Right to Life and Personal Liberty (Article 21)',
              explanation: 'Declares that no person shall be deprived of their life or personal liberty except according to procedure established by law. The Judiciary has expanded this to include the right to privacy, clean environment, livelihood, and speedy trial.',
              subSectionCode: 'Article 21',
            ),
          ],
          practicalExplanation: 'In litigation, any statute, police circular, or executive order that violates these Articles can be struck down as unconstitutional. When representing a client whose license has been arbitrarily cancelled, or who has been illegally detained, the primary recourse is asserting a violation of Articles 14 and 21.',
          examples: [
            LegalExample(
              scenario: 'A municipal corporation bans street food vendors from operating at night without providing any written reasons, while allowing indoor restaurants to stay open 24/7.',
              legalOutcome: 'The ban is highly likely to be struck down as a violation of Article 14 (arbitrary classification) and Article 19(1)(g) (right to practice trade or business).',
              legalExplanation: 'The municipality failed to show any intelligible differentia or rational nexus for distinguishing street vendors from restaurants under public order or health grounds.',
            ),
          ],
          realWorldUsage: 'Lawyers invoke Article 21 in bail applications to argue that prolonged pre-trial detention without active progress in trial constitutes an unjust deprivation of personal liberty.',
          draftTitle: 'Format of Constitutional Writ Petition (Basic Outline)',
          draftTemplate: '''IN THE HIGH COURT OF JUDICATURE AT [CITY]
(WRIT JURISDICTION)
WRIT PETITION NO. ______ OF 2026

IN THE MATTER OF:
[Petitioner Name]                               ... Petitioner
Versus
State of [State Name] & Others                  ... Respondents

PETITION UNDER ARTICLE 226 OF THE CONSTITUTION OF INDIA FOR ISSUANCE OF A WRIT OF MANDAMUS OR ANY OTHER APPROPRIATE WRIT.

THE HUMBLE PETITION OF THE PETITIONER ABOVE-NAMED MOST RESPECTFULLY SHOWETH:
1. The Petitioner is a citizen of India residing at [Address] and is filing this petition to protect their Fundamental Right under Article 21/19.
2. Brief Facts of the case...
3. Grounds of Challenge (e.g., The actions of the Respondents are arbitrary, unjust, and violate Article 14...).
4. Prayer: It is therefore prayed that this Hon'ble Court may be pleased to issue a Writ of Mandamus directing Respondent No. 2 to revoke the impugned order dated [Date]...''',
          bestPractices: [
            'Always verify if the entity you are suing falls under the definition of "State" under Article 12.',
            'Ensure alternative statutory remedies are exhausted before filing a Writ, unless there is a patent violation of Fundamental Rights.'
          ],
          commonMistakes: [
            'Filing a writ petition against a purely private entity where no public duty is involved.',
            'Vague pleadings without raising specific grounds linking the facts to constitutional articles.'
          ],
          summary: 'Articles 14, 19, and 21 protect citizens against State overreach. They ensure equal treatment, guard vital freedoms under reasonable restrictions, and dynamically preserve personal liberty.'
        ),
        LegalLesson(
          id: 'm1_l2',
          title: 'The Five Constitutional Writs',
          subtitle: 'Articles 32 and 226 of the Indian Constitution',
          introduction: 'Rights are meaningless without remedies. The Constitution provides the right to constitutional remedies under Article 32 (Supreme Court) and Article 226 (High Court). These courts have the power to issue five specific prerogative writs to enforce fundamental and legal rights.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Habeas Corpus (To have the body)',
              explanation: 'An order issued to a person or authority who has detained another, directing them to produce the body of the detainee before the court to check the validity of the detention.',
              subSectionCode: 'Writ of Habeas Corpus',
            ),
            CoreConcept(
              conceptName: 'Mandamus (We command)',
              explanation: 'Issued to a public official, public body, corporation, inferior court, or tribunal, commanding them to perform a public duty that they have failed or refused to perform.',
              subSectionCode: 'Writ of Mandamus',
            ),
            CoreConcept(
              conceptName: 'Certiorari (To be certified)',
              explanation: 'Issued by a higher court to a lower court or tribunal to quash its order because it exceeded its jurisdiction, acted without jurisdiction, or violated principles of natural justice.',
              subSectionCode: 'Writ of Certiorari',
            ),
          ],
          practicalExplanation: 'Writs are the fastest way to obtain urgent reliefs from the State. If a client is picked up by police and not produced before a magistrate within 24 hours (violating Article 22(2)), a Writ of Habeas Corpus is filed immediately in the High Court.',
          examples: [
            LegalExample(
              scenario: 'An applicant passes a public service commission exam, but the commission refuses to publish the appointment list for over a year without justification.',
              legalOutcome: 'A Writ of Mandamus can be filed to compel the public commission to perform its statutory duty.',
              legalExplanation: 'The applicant has a legal right to a fair evaluation process, and the commission has a corresponding public duty to complete the recruitment process.',
            ),
          ],
          realWorldUsage: 'If an administrative tribunal passes a disciplinary order against a government employee without giving them a chance to be heard, the employee files a Writ of Certiorari to quash the order.',
          bestPractices: [
            'Specify the exact public duty that the respondent failed to perform in a Mandamus petition.',
            'Do not file Certiorari unless a final order or decision has been passed by the lower authority.'
          ],
          commonMistakes: [
            'Filing Mandamus without first serving a demand representation to the official asking them to perform their duty.',
            'Confusing Certiorari (which quashes a finished order) with Prohibition (which stops an ongoing proceeding).'
          ],
          summary: 'Writs (Habeas Corpus, Mandamus, Certiorari, Prohibition, Quo Warranto) are powerful legal instruments for checking administrative excesses and protecting individual liberties.'
        ),
      ],
      quiz: LegalQuiz(
        id: 'q1',
        title: 'Constitutional Law Mastery Quiz',
        questions: [
          QuizQuestion(
            id: 'q1_1',
            questionText: 'Which writ is appropriate if an individual is held in custody by a private security firm without any legal authority?',
            options: [
              'Writ of Mandamus',
              'Writ of Habeas Corpus',
              'Writ of Certiorari',
              'Writ of Quo Warranto'
            ],
            correctOptionIndex: 1,
            explanation: 'Habeas Corpus is the only writ that can be issued against both public authorities and private individuals to test the legality of physical detention.'
          ),
          QuizQuestion(
            id: 'q1_2',
            questionText: 'Under Article 14, what is required for a classification to be deemed constitutional?',
            options: [
              'It must be completely uniform without any distinctions.',
              'It must have an intelligible differentia and a rational nexus to the objective.',
              'It must be approved by the President of India.',
              'It only applies to citizens, not corporations.'
            ],
            correctOptionIndex: 1,
            explanation: 'To satisfy Article 14, any classification must have an "intelligible differentia" (clear distinguishing factors) and a "rational nexus" to the object sought to be achieved.'
          )
        ],
      ),
    ),

    // MODULE 2: SUBSTANTIVE CRIMINAL LAW (IPC VS BNS)
    LegalModule(
      id: 'm2',
      title: 'Substantive Criminal Law',
      description: 'Understand the definition of crimes, acts, and omissions, focusing on the historical Indian Penal Code (IPC) and the new Bharatiya Nyaya Sanhita (BNS).',
      category: 'Criminal Law',
      difficulty: ModuleDifficulty.intermediate,
      lessons: [
        LegalLesson(
          id: 'm2_l1',
          title: 'Culpable Homicide vs. Murder',
          subtitle: 'Section 299/300 IPC vs. Section 98/100 BNS',
          introduction: 'All murders are culpable homicides, but all culpable homicides are not murders. This legal distinction is one of the most critical topics in Indian criminal law. The Bharatiya Nyaya Sanhita (BNS) has consolidated these offenses, changing section numbers and refining exceptions.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Culpable Homicide (IPC 299 / BNS 98)',
              explanation: 'Causing death by doing an act with the intention of causing death, or causing such bodily injury as is likely to cause death, or with the knowledge that the act is likely to cause death.',
              subSectionCode: 'Section 98 BNS (formerly Sec 299 IPC)',
            ),
            CoreConcept(
              conceptName: 'Murder (IPC 300 / BNS 100)',
              explanation: 'A severe form of culpable homicide where the act is done with high-level certainty of causing death, without falling under the five exceptions (e.g., grave and sudden provocation, private defense, sudden fight).',
              subSectionCode: 'Section 100 BNS (formerly Sec 300 IPC)',
            ),
            CoreConcept(
              conceptName: 'Punishment for Murder (IPC 302 / BNS 101)',
              explanation: 'BNS Section 101 now provides the punishment for murder (death or life imprisonment), and introduces a specific clause for mob-lynching (group murder on grounds of race, caste, community, etc.) with death or life imprisonment.',
              subSectionCode: 'Section 101 BNS (formerly Sec 302 IPC)',
            ),
          ],
          practicalExplanation: 'For the defense, the primary objective is to prove that the client\'s actions fell under one of the exceptions of Section 300 IPC / 100 BNS (such as sudden heat of passion or exercise of private defense) to reduce the charge from Murder to Culpable Homicide Not Amounting to Murder, which carries a lesser sentence.',
          examples: [
            LegalExample(
              scenario: 'A discovers B in his home attempting to assault his child. A, in sudden heat of passion, grabs a heavy iron rod and strikes B once on the head, causing B\'s death.',
              legalOutcome: 'Culpable Homicide Not Amounting to Murder under Exception 1 (Grave and Sudden Provocation) or Exception 2 (Private Defense).',
              legalExplanation: 'A had no premeditated intention to murder, but acted under immediate provocation to defend his family, reducing the severity from murder.',
            ),
          ],
          realWorldUsage: 'In trials, prosecutors must establish "mens rea" (guilty mind) and show that the injury inflicted was sufficient in the ordinary course of nature to cause death.',
          draftTitle: 'Logical Logic Draft for Criminal Charge Analysis',
          draftTemplate: '''// Decision model representation of criminal liability for death
bool analyzeHomicideLiability({
  required bool causedDeath,
  required bool intentionToCauseDeath,
  required bool intentionToCauseBodilyInjuryLikelyToCauseDeath,
  required bool knowledgeOfLikelyDeath,
  required bool fallsUnderExceptions
}) {
  if (!causedDeath) return false;
  
  if (intentionToCauseDeath || intentionToCauseBodilyInjuryLikelyToCauseDeath) {
    if (fallsUnderExceptions) {
      // Culpable Homicide Not Amounting to Murder (BNS Sec 98 / IPC Sec 299)
      return true; 
    } else {
      // Murder (BNS Sec 100 / IPC Sec 300)
      return true;
    }
  }
  
  if (knowledgeOfLikelyDeath) {
    // Culpable Homicide (Lesser degree)
    return true;
  }
  
  return false; // Accidental or justifiable death
}''',
          bestPractices: [
            'Carefully analyze the medical examiner\'s report (post-mortem) to establish the direct connection between the accused\'s act and the victim\'s death.',
            'Check for weapon characteristics and force applied to assess whether intention or mere knowledge is established.'
          ],
          commonMistakes: [
            'Assuming all killings are Murder. Check the exceptions carefully (e.g. Section 100 BNS Exceptions 1 to 5).',
            'Failing to establish the chain of custody for the weapon used in the offence.'
          ],
          summary: 'The difference between culpable homicide and murder lies in the degree of intention and knowledge. The new BNS codifies these under Sections 98 and 100, while adding stringent provisions for group crimes.'
        ),
        LegalLesson(
          id: 'm2_l2',
          title: 'Offences against Property: Theft',
          subtitle: 'Section 378/379 IPC vs. Section 303 BNS',
          introduction: 'Theft is the dishonest movement of movable property out of the possession of any person without their consent. The BNS has unified theft definitions and introduced severe punishments for repeated offences, community service provisions, and snatches.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Definition of Theft (IPC 378 / BNS 303(1))',
              explanation: 'Five ingredients must be met: (1) Dishonest intention, (2) Movable property, (3) Out of possession of another, (4) Without consent, (5) Moving the property in order to take it.',
              subSectionCode: 'Section 303(1) BNS',
            ),
            CoreConcept(
              conceptName: 'Punishment for Theft (IPC 379 / BNS 303(2))',
              explanation: 'BNS Section 303(2) sets the imprisonment up to 3 years, or with fine, or both. For a second conviction, it specifies a mandatory imprisonment of not less than 1 year. Community service is introduced as an alternative for petty theft.',
              subSectionCode: 'Section 303(2) BNS',
            ),
            CoreConcept(
              conceptName: 'Snatching (BNS 304)',
              explanation: 'BNS introduces a distinct category of "Snatching" (e.g., gold chain or mobile snatching from a pedestrian), which was previously tried under theft or robbery in IPC. It carries a sentence of up to 3 years.',
              subSectionCode: 'Section 304 BNS',
            ),
          ],
          practicalExplanation: 'When defending a theft charge, if you can prove that the property was moved under a bona fide claim of right (believing it belonged to the client), the core requirement of "dishonest intention" is absent, and the charge will fail.',
          examples: [
            LegalExample(
              scenario: 'X finds Y\'s watch on Y\'s table. X takes it and puts it in his pocket intending to return it later for a reward, without Y\'s knowledge.',
              legalOutcome: 'X is guilty of theft as soon as he moves the watch with the intention of keeping it from Y\'s possession, even if temporary.',
              legalExplanation: 'The movement of the watch was done dishonestly to deprive Y of its immediate possession without Y\'s consent.',
            ),
          ],
          realWorldUsage: 'If an employee takes company laptops home without authorization to use them for personal work, they can be prosecuted under Section 303 BNS / 378 IPC.',
          bestPractices: [
            'Verify if the property is movable. Real estate (land) cannot be the subject of theft, though trees or crops severed from land can be.',
            'Confirm if the possession was physical or constructive at the time of the alleged offense.'
          ],
          commonMistakes: [
            'Conflating Theft (no force used) with Robbery (theft + immediate fear of death or hurt).',
            'Assuming consent is valid if obtained through threat or misrepresentation.'
          ],
          summary: 'Theft requires dishonest movement of movable property out of another\'s possession without consent. BNS Section 303 maintains these core definitions while updating penalties and introducing community service.'
        ),
      ],
      quiz: LegalQuiz(
        id: 'q2',
        title: 'Substantive Criminal Law Quiz',
        questions: [
          QuizQuestion(
            id: 'q2_1',
            questionText: 'Under the new Bharatiya Nyaya Sanhita (BNS), which section defines and penalizes simple theft?',
            options: [
              'Section 378',
              'Section 303',
              'Section 101',
              'Section 314'
            ],
            correctOptionIndex: 1,
            explanation: 'Section 303 of the BNS defines and penalizes theft, replacing Sections 378 and 379 of the legacy Indian Penal Code (IPC).'
          ),
          QuizQuestion(
            id: 'q2_2',
            questionText: 'What critical new penalty option does the BNS introduce for first-time petty theft?',
            options: [
              'Solitary Confinement',
              'Community Service',
              'Deportation',
              'Asset Forfeiture'
            ],
            correctOptionIndex: 1,
            explanation: 'The BNS has introduced "Community Service" as a modern alternative punishment for minor offences, including petty theft under specified values.'
          )
        ],
      ),
    ),

    // MODULE 3: PROCEDURAL CRIMINAL LAW (CRPC VS BNSS)
    LegalModule(
      id: 'm3',
      title: 'Procedural Criminal Law',
      description: 'Follow the trial process from FIR and arrest to court proceedings under the historic CrPC and the new Bharatiya Nagarik Suraksha Sanhita (BNSS).',
      category: 'Criminal Procedure',
      difficulty: ModuleDifficulty.advanced,
      lessons: [
        LegalLesson(
          id: 'm3_l1',
          title: 'First Information Report (FIR)',
          subtitle: 'Section 154 CrPC vs. Section 173 BNSS',
          introduction: 'The FIR is the starting point of criminal procedure for cognizable offences. Under the BNSS, the procedural requirements of FIRs have been modernized, introducing the formal concept of "Zero FIR" and digital/electronic communication of information.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Registration of FIR (CrPC 154 / BNSS 173)',
              explanation: 'Information relating to the commission of a cognizable offence is given to an officer in charge of a police station. It must be written down and signed by the informant.',
              subSectionCode: 'Section 173 BNSS (formerly Sec 154 CrPC)',
            ),
            CoreConcept(
              conceptName: 'Zero FIR (BNSS 173(1))',
              explanation: 'Codifies that an informant can file an FIR at any police station, irrespective of where the crime took place. The station registers it with a "0" serial number and transfers it to the jurisdictional station.',
              subSectionCode: 'Section 173(1) BNSS',
            ),
            CoreConcept(
              conceptName: 'Electronic Information (BNSS 173(1) Proviso)',
              explanation: 'Information given electronically must be signed by the informant within three days before it is formally registered as an FIR.',
              subSectionCode: 'Section 173(1) Proviso BNSS',
            ),
          ],
          practicalExplanation: 'For defense lawyers, the delay in lodging an FIR is a critical point. If an FIR is lodged days after the incident without a valid explanation, it suggests planning and afterthought, which can weaken the prosecution\'s case.',
          examples: [
            LegalExample(
              scenario: 'An assault occurs during a train journey between Delhi and Jaipur. The victim registers an FIR immediately at Jaipur station, even though the incident occurred in another jurisdiction.',
              legalOutcome: 'The Jaipur police register a Zero FIR and transfer the case files to the railway police station with jurisdiction.',
              legalExplanation: 'Section 173 of the BNSS mandates that police cannot refuse to register an FIR based on lack of territorial jurisdiction.',
            ),
          ],
          realWorldUsage: 'If a police officer refuses to register an FIR, the citizen can send the information in writing to the Superintendent of Police (SP) under Section 173(4) BNSS / 154(3) CrPC.',
          bestPractices: [
            'Ensure the FIR contains the names of the accused, description of the incident, names of witnesses, and the weapons used, if known.',
            'Obtain a free copy of the FIR immediately after registration, as guaranteed by law.'
          ],
          commonMistakes: [
            'Failing to read the recorded FIR before signing it to ensure all details are correct.',
            'Assuming police are obligated to investigate non-cognizable offences without a Magistrate\'s order.'
          ],
          summary: 'An FIR initiates criminal investigation for cognizable cases. The BNSS updates this process by formalizing Zero FIRs and allowing electronic reporting, subject to verification.'
        ),
        LegalLesson(
          id: 'm3_l2',
          title: 'Understanding Bail and Anticipatory Bail',
          subtitle: 'Section 437/438 CrPC vs. Section 480/482 BNSS',
          introduction: 'Bail is the temporary release of an accused person awaiting trial. The law divides offences into Bailable (bail is a right) and Non-Bailable (bail is a judicial discretion). Anticipatory bail allows an individual to apply for release before an arrest is made.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Bailable vs Non-Bailable (BNSS 480 / CrPC 437)',
              explanation: 'In bailable offences, the police officer or court must grant bail upon the accused presenting securities. In non-bailable offences, bail is not a right; the court decides based on the gravity of the offence.',
              subSectionCode: 'Section 480 BNSS (formerly Sec 437 CrPC)',
            ),
            CoreConcept(
              conceptName: 'Anticipatory Bail (CrPC 438 / BNSS 482)',
              explanation: 'An application filed in the Court of Session or High Court by a person who fears arrest for a non-bailable offence, directing that in the event of arrest, they shall be released on bail.',
              subSectionCode: 'Section 482 BNSS (formerly Sec 438 CrPC)',
            ),
            CoreConcept(
              conceptName: 'Conditions for Bail',
              explanation: 'Courts impose conditions such as surrendering the passport, cooperating with the investigation, and not contacting or threatening witnesses.',
              subSectionCode: 'Section 482(2) BNSS',
            ),
          ],
          practicalExplanation: 'In white-collar crimes or family disputes where false implications are common, filing for anticipatory bail immediately after an FIR is registered is crucial to prevent arrest and public humiliation.',
          examples: [
            LegalExample(
              scenario: 'A businessman is falsely accused of cheating by a business competitor who threatens to have him arrested by the local police.',
              legalOutcome: 'The businessman files a petition for anticipatory bail under Section 482 BNSS in the Sessions Court, presenting evidence of the commercial nature of the dispute.',
              legalExplanation: 'The court grants anticipatory bail, directing that if the police arrest him, he must be released on a personal bond of ₹50,000.',
            ),
          ],
          realWorldUsage: 'If an accused has been in jail for half of the maximum imprisonment period for the offence, they can apply for release on a personal bond under Section 479 BNSS.',
          bestPractices: [
            'Show that the accused has deep roots in society and is not a flight risk when applying for bail.',
            'Highlight that the investigation is complete and charge sheet has been filed to argue that custody is no longer required.'
          ],
          commonMistakes: [
            'Filing a bail application in the High Court while the Sessions Court application is still pending.',
            'Violating any bail condition, which is a ground for immediate cancellation of the bail.'
          ],
          summary: 'Bail balances the presumption of innocence with public safety. The BNSS maintains the core principles of anticipatory bail under Section 482, while introducing timeline controls.'
        ),
      ],
      quiz: LegalQuiz(
        id: 'q3',
        title: 'Procedural Criminal Law Quiz',
        questions: [
          QuizQuestion(
            id: 'q3_1',
            questionText: 'Under the BNSS, what is the maximum time limit for an informant to sign an FIR that was submitted electronically?',
            options: [
              '24 hours',
              '3 days',
              '7 days',
              '30 days'
            ],
            correctOptionIndex: 1,
            explanation: 'Section 173(1) of the BNSS mandates that if information is sent electronically, it must be signed by the informant within 3 days for the FIR to be formally registered.'
          ),
          QuizQuestion(
            id: 'q3_2',
            questionText: 'Which court has the jurisdiction to grant Anticipatory Bail under Section 482 of the BNSS?',
            options: [
              'Only the Supreme Court of India',
              'The Magistrate Court and Sessions Court',
              'The Sessions Court and the High Court',
              'Only the local Police Station'
            ],
            correctOptionIndex: 2,
            explanation: 'Anticipatory bail applications under Section 482 BNSS (formerly Sec 438 CrPC) can only be filed in the Sessions Court or the High Court.'
          )
        ],
      ),
    ),

    // MODULE 4: LAW OF EVIDENCE (IEA VS BSA)
    LegalModule(
      id: 'm4',
      title: 'Law of Evidence',
      description: 'Learn how facts are proved in court, what is admissible, and the new rules for electronic records under the historical IEA and the new BSA.',
      category: 'Evidence Law',
      difficulty: ModuleDifficulty.intermediate,
      lessons: [
        LegalLesson(
          id: 'm4_l1',
          title: 'Confessions and Admissibility',
          subtitle: 'Section 25-27 IEA vs. Section 23-25 BSA',
          introduction: 'Not everything said by an accused is admissible in a court of law. To prevent police coercion, Indian evidence law excludes confessions made to police officers. However, statements leading to the discovery of a fact are admissible.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Confession to Police (IEA 25 / BSA 23(1))',
              explanation: 'No confession made to a police officer shall be proved against a person accused of any offence. This is an absolute bar to prevent forced confessions.',
              subSectionCode: 'Section 23(1) BSA',
            ),
            CoreConcept(
              conceptName: 'Confession in Custody (IEA 26 / BSA 23(2))',
              explanation: 'Confessions made while in police custody are inadmissible unless made in the immediate presence of a Magistrate.',
              subSectionCode: 'Section 23(2) BSA',
            ),
            CoreConcept(
              conceptName: 'Information Leading to Discovery (IEA 27 / BSA 24)',
              explanation: 'When a fact is discovered as a result of information received from an accused in police custody, that portion of the information which relates distinctly to the fact discovered is admissible.',
              subSectionCode: 'Section 24 BSA',
            ),
          ],
          practicalExplanation: 'If an accused tells the police, "I killed the victim and hid the knife under the bridge," only the part "hid the knife under the bridge" and the subsequent recovery of the knife are admissible in evidence. The confession of murder remains inadmissible.',
          examples: [
            LegalExample(
              scenario: 'While in police custody, an accused confesses to theft. He also points out the exact locker where the stolen cash is kept. The police recover the cash.',
              legalOutcome: 'The recovery of cash and the statement pointing out the locker are admissible. The confession of theft is inadmissible.',
              legalExplanation: 'Section 24 of the BSA allows the admission of statements that lead to the physical discovery of material facts in the case.',
            ),
          ],
          realWorldUsage: 'Defense lawyers scrutinize the recovery memo (Panchnama) to check if the witnesses were present when the object was discovered.',
          bestPractices: [
            'Ensure the recovery of a weapon is witnessed by independent public witnesses, not just police officers.',
            'Confirm that the discovery statement of the accused was recorded in writing before the recovery took place.'
          ],
          commonMistakes: [
            'Allowing the entire confession statement to be read into evidence during trial instead of restricting it to the discovery part.',
            'Failing to challenge recoveries where the place of discovery was open and accessible to the public.'
          ],
          summary: 'Confessions to police officers are inadmissible to protect the rights of the accused. Only facts discovered as a result of custody statements are admitted under Section 24 of the BSA.'
        ),
        LegalLesson(
          id: 'm4_l2',
          title: 'Admissibility of Electronic Records',
          subtitle: 'Section 65B IEA vs. Section 63 BSA',
          introduction: 'In the digital age, electronic evidence (emails, WhatsApp chats, CCTV footage) is critical. Under the Indian Evidence Act, Section 65B required a certificate. The Bharatiya Sakshya Adhiniyam (BSA) Section 63 has formalized and expanded this process, recognizing electronic records as primary evidence in specific cases.',
          coreConcepts: [
            CoreConcept(
              conceptName: 'Electronic Records as Evidence (BSA 63)',
              explanation: 'Recognizes electronic records as admissible evidence. They must be accompanied by a certificate to establish their source, device ownership, and that the device was operating properly.',
              subSectionCode: 'Section 63 BSA',
            ),
            CoreConcept(
              conceptName: 'Primary vs Secondary Electronic Evidence',
              explanation: 'If the original device (e.g. mobile phone, hard disk) is produced in court, it is primary evidence. If a printout or copy is produced, it requires a certificate under Section 63.',
              subSectionCode: 'Section 63(1) & (2) BSA',
            ),
            CoreConcept(
              conceptName: 'Certificate Format (BSA Schedule)',
              explanation: 'The BSA provides a standard template for the electronic evidence certificate. It must be signed by a person in charge of the device or an expert.',
              subSectionCode: 'BSA Schedule',
            ),
          ],
          practicalExplanation: 'When presenting WhatsApp chats in court, you must attach a Section 63 certificate signed by the client confirming that the phone is theirs, the chat printout is accurate, and the phone was working properly during the chat exchange.',
          examples: [
            LegalExample(
              scenario: 'A prosecutor presents a printout of an email exchange showing a fraudulent transaction, without attaching any certificate regarding the server or the computer.',
              legalOutcome: 'The email printout will be rejected by the court as inadmissible secondary evidence.',
              legalExplanation: 'Section 63 of the BSA requires a formal certificate for all digital copies to prevent alteration and tampering.',
            ),
          ],
          realWorldUsage: 'CCTV footage of an accident recorded on a commercial server must be certified by the IT manager of the building using the BSA Schedule format.',
          bestPractices: [
            'Draft the electronic certificate precisely as per the format specified in the Schedule to the BSA.',
            'Preserve hash values of digital files to prove they were not modified after retrieval.'
          ],
          commonMistakes: [
            'Failing to submit the certificate at the time of filing the charge sheet or complaint.',
            'Assuming that taking a screenshot on another phone constitutes primary evidence.'
          ],
          summary: 'Electronic records require certification under Section 63 BSA to ensure authenticity, unless the original device is produced as primary evidence.'
        ),
      ],
      quiz: LegalQuiz(
        id: 'q4',
        title: 'Law of Evidence Quiz',
        questions: [
          QuizQuestion(
            id: 'q4_1',
            questionText: 'Under Section 23(1) of the BSA, what is the status of a confession made directly to a police officer?',
            options: [
              'It is fully admissible in court.',
              'It is admissible if witnessed by two people.',
              'It is completely inadmissible.',
              'It is admissible only for petty crimes.'
            ],
            correctOptionIndex: 2,
            explanation: 'Section 23(1) of the BSA retains the legacy rule that confessions made to police officers are inadmissible to protect against coercive interrogation.'
          ),
          QuizQuestion(
            id: 'q4_2',
            questionText: 'Which section of the Bharatiya Sakshya Adhiniyam (BSA) deals with the certification of electronic records?',
            options: [
              'Section 65B',
              'Section 63',
              'Section 24',
              'Section 173'
            ],
            correctOptionIndex: 1,
            explanation: 'Section 63 of the BSA deals with the admissibility and certification of electronic records, replacing Section 65B of the legacy Indian Evidence Act (IEA).'
          )
        ],
      ),
    ),
  ];

  static const List<InterviewQuestion> interviewQuestions = [
    InterviewQuestion(
      id: 'iq1',
      question: 'What is the key difference between a bailable and a non-bailable offence?',
      answer: 'In a bailable offence, bail is a matter of right for the accused, and the police or court is legally obligated to release them upon furnishing bail bonds. In a non-bailable offence, bail is not a right but a matter of judicial discretion, depending on factors like the gravity of the crime, risk of witness tampering, and flight risk.',
      category: 'Criminal Procedure',
      level: ModuleDifficulty.beginner,
    ),
    InterviewQuestion(
      id: 'iq2',
      question: 'How does the BNS distinguish between Culpable Homicide and Murder?',
      answer: 'Defined in Section 98 (Culpable Homicide) and Section 100 (Murder) of the BNS, the distinction lies in the degree of probability of causing death. Murder is a aggravated form of homicide where the act is done with immediate, definite intention of causing death or bodily injury which is sufficient in the ordinary course of nature to cause death, without falling into the five exceptions (sudden provocation, self-defense, sudden fight, etc.).',
      category: 'Criminal Law',
      level: ModuleDifficulty.intermediate,
    ),
    InterviewQuestion(
      id: 'iq3',
      question: 'What is the purpose and evidentiary value of a statement recorded under Section 24 of the BSA (formerly Section 27 IEA)?',
      answer: 'Section 24 of the BSA creates an exception to the rule against police confessions. It states that when any fact is discovered in consequence of information received from an accused in custody, only that part of the information which relates distinctly to the fact discovered (such as where a weapon is hidden) is admissible. Its purpose is to allow verified material evidence while excluding coerced narrative confessions.',
      category: 'Evidence Law',
      level: ModuleDifficulty.advanced,
    ),
    InterviewQuestion(
      id: 'iq4',
      question: 'What is a "Zero FIR" and under what section is it codified in the BNSS?',
      answer: 'A Zero FIR is an FIR registered at any police station regardless of whether the crime took place within its territorial jurisdiction. It is given a serial number "0" and later transferred to the appropriate station. It has been codified for the first time in Section 173(1) of the BNSS, making it a statutory right for citizens.',
      category: 'Criminal Procedure',
      level: ModuleDifficulty.beginner,
    ),
    InterviewQuestion(
      id: 'iq5',
      question: 'What is the "doctrine of reasonable classification" under Article 14?',
      answer: 'The doctrine of reasonable classification allows the State to make laws that treat different groups differently, provided the classification is not arbitrary. It requires two conditions: (1) Intelligible differentia, meaning a clear, logical basis for grouping, and (2) Rational nexus, meaning the grouping must have a logical relationship to the object sought to be achieved by the legislation.',
      category: 'Constitutional Law',
      level: ModuleDifficulty.intermediate,
    ),
  ];

  static const List<ProjectShowcase> projectShowcases = [
    ProjectShowcase(
      id: 'p1',
      title: 'Drafting an FIR (First Information Report)',
      description: 'Learn the exact legal structure, required details, and phrasing needed to draft a legally sound FIR for a cognizable offense under Section 173 BNSS.',
      difficulty: ModuleDifficulty.beginner,
      timeEstimate: '30 mins',
      architectureExplanation: 'An FIR must be structured chronologically. It should clearly establish the commission of a cognizable offence, specify the date, time, and location, name the suspect and witnesses, and detail the sequence of events without speculation.',
      legalFlowSteps: [
        'Identify jurisdiction: File at the nearest police station or use a Zero FIR if urgent.',
        'Address the Station House Officer (SHO) with station details.',
        'State the Subject: Request to register an FIR under relevant sections (e.g. Theft, Assault).',
        'Details of Informant: Provide name, address, contact, and ID.',
        'Specify Incident details: Date, time, exact location, and suspect description.',
        'Narrative Body: Detail the sequence of events in clear, active language.',
        'Signature and Date: Sign the written copy and obtain a free copy with GD number.'
      ],
      documentTitle: 'Sample Draft of a Written FIR Complaint',
      documentTemplate: '''To,
The Station House Officer,
[Name of Police Station] Police Station,
[City/District], [State]

Date: [Current Date]

SUBJECT: COMPLAINT FOR REGISTRATION OF FIR FOR THEFT OF VEHICLE UNDER SECTION 303 OF THE BHARATIYA NYAYA SANHITA, 2023.

Respected Sir/Madam,

I, [Informant Name], son of [Father's Name], residing at [Informant Address], holding Mobile Number [Number], bring the following facts to your attention:

1. That on [Date of Incident] at approximately [Time, e.g., 9:30 PM], I parked my motorcycle (Brand: [Brand], Registration No: [Reg No], Color: [Color]) outside my residence at the address mentioned above.
2. That on the next morning, i.e., [Next Date] at [Time], I went outside and discovered that my motorcycle was missing from the parking spot.
3. That I made inquiries in the neighborhood, but no one had seen the vehicle. I suspect that unknown persons have dishonestly taken my motorcycle without my consent.
4. The estimated value of the stolen vehicle is ₹[Value].

It is therefore requested that a First Information Report (FIR) be registered under Section 303 BNS and an investigation be initiated to recover my vehicle.

Yours faithfully,


([Signature])
[Informant Name]''',
    ),
    ProjectShowcase(
      id: 'p2',
      title: 'Legal Notice for Breach of Contract',
      description: 'Master the formal notification process sent to a defaulting party to demand compliance or damages before initiating civil litigation.',
      difficulty: ModuleDifficulty.intermediate,
      timeEstimate: '45 mins',
      architectureExplanation: 'A legal notice must establish the existence of a valid contract, the specific terms breached, the damage caused, a clear demand for rectification within a set timeframe (usually 15 days), and a statement of intent to file a suit.',
      legalFlowSteps: [
        'Use Advocate letterhead (or personal name) with clear contact details.',
        'Address the defaulting party (the Addressee) formally.',
        'Set the Subject outlining the agreement date and the nature of the breach.',
        'Draft the Facts: Date of Agreement, consideration, and obligations.',
        'State the Breach: Specify how the addressee failed to meet obligations.',
        'Specify the Damage/Demand: State the financial loss and clear demand.',
        'Provide a Notice Period: Issue a strict 15-day timeline to comply.',
        'Signature: Finalize with signature and dispatch via Registered Post with AD.'
      ],
      documentTitle: 'Standard Legal Notice Template',
      documentTemplate: '''ADVOCATE [NAME]
Chamber No. [No.], [High Court Name], [City]
Contact: [Phone/Email]

Date: [Current Date]

To,
[Addressee Name]
[Addressee Address]

SUBJECT: LEGAL NOTICE FOR BREACH OF CONTRACT DATED [AGREEMENT DATE] AND DEMAND FOR PAYMENT OF ₹[AMOUNT].

Under instructions from my client, [Client Name], residing at [Client Address], I hereby serve you with the following Legal Notice:

1. That my client and you entered into a written agreement dated [Agreement Date] for the provision of [Services/Goods Description] for a total consideration of ₹[Total Consideration].
2. That as per Clause [No.] of the said agreement, you were obligated to deliver the completed work on or before [Due Date].
3. That despite my client paying an advance of ₹[Advance Paid], you have failed to deliver the work and have remained unresponsive to emails and calls since [Date].
4. That your failure constitutes a material breach of contract, causing my client financial losses and mental harassment.

I hereby call upon you to refund the advance amount of ₹[Advance Paid] along with interest at 18% p.a. within 15 days of receiving this notice, failing which my client has given me instructions to initiate civil and criminal proceedings against you in a court of competent jurisdiction.

A copy of this notice is retained in my office for record.

Yours sincerely,


([Signature])
Advocate [Name]''',
    )
  ];
}
