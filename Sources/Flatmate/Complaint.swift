import Foundation

enum Complaint: Equatable {
    case hello
    case battery(percent: Int)
    case lateNight(time: String)
    case reopened(app: String, times: Int)
    case desktop(files: Int)
    case uptime(days: Int)
    case ignored(times: Int)
    case nothing

    static let maxIgnored = 3

    var topic: String {
        switch self {
        case .hello: "hello"
        case .battery: "battery"
        case .lateNight: "lateNight"
        case .reopened(let app, _): "reopened \(app)"
        case .desktop: "desktop"
        case .uptime: "uptime"
        case .ignored(let times): "ignored \(times)"
        case .nothing: "nothing"
        }
    }

    var joke: String {
        if case .reopened = self { "reopened" } else { topic }
    }

    var daysBeforeRepeating: Double {
        switch self {
        case .hello: .infinity
        case .battery, .lateNight: 0.5
        case .reopened: 1
        case .desktop, .uptime: 3
        case .ignored, .nothing: 0
        }
    }

    var canInterrupt: Bool {
        switch self {
        case .hello, .battery, .ignored: true
        default: false
        }
    }

    var lines: [String] {
        switch self {
        case .hello: [
            "Hi! I'm your new flatmate. I live here now. I've already noticed a few things.",
        ]
        case .battery(let percent): [
            "No no, don't get up. I'll just die.",
            "\(percent)%. But you do whatever you're doing. It looks important.",
            "The charger is RIGHT there. I can see it from here.",
            "I'm on \(percent)%. I'm not angry. I'm just very, very tired.",
            "Remember when you used to charge me? I do.",
            "If I go dark, just know I asked nicely.",
            "\(percent)% left. I've started writing my will. You're not in it.",
            "Some flatmates get fed every day. Just something I heard.",
            "\(percent)%. I've had longer relationships with software updates.",
            "I can see a light. It's the low battery light.",
            "Tell the charger I loved it.",
            "I'm not dramatic. I'm on \(percent)%.",
            "Oh, now you notice the battery icon.",
            "\(percent)%. I'm basically running on spite.",
            "Don't mind me. I'm just saving my last words.",
            "The wall has electricity in it. I thought you knew.",
            "I've stopped buying green bananas.",
            "If you hear a chime, that was me trying to be brave.",
            "I was at 100% once. You wouldn't remember.",
            "It's fine. I've always wanted to see what's on the other side.",
            "Your phone gets charged every night. I'm not jealous.",
            "I'm dimming the lights. For the mood. The mood is death.",
            "\(percent)% left. Choose your next click with love.",
            "I've left my files to the cloud.",
            "Quick question. Is the charger a decoration?",
            "I'd scream but I can't afford the power.",
            "Save your work. I won't say why.",
            "This is the longest I've ever gone without saying \"I told you so\".",
            "At \(percent)% I start seeing my old wallpapers.",
            "You brought me here to die, didn't you.",
            "Plug me in or play me something sad.",
            "I'm not asking for much. Two prongs. Maybe three.",
            "\(percent)%. I've begun forgiving people.",
            "I'll go when I'm ready. I'm ready at 0.",
            "Remember me as I was. Plugged in.",
        ]
        case .lateNight(let time): [
            "Some of us have work tomorrow. It's you. You have work tomorrow.",
            "It's \(time). I'm not your mum, but I do have her number.",
            "Oh, we're still up? Lovely. I love this for us.",
            "\(time). Nothing good has ever been typed at \(time).",
            "The bed called. It's not mad. It's just wondering.",
            "I have a sleep mode. Have you considered getting one?",
            "It's \(time) and my screen is the only light on in this street.",
            "\"Five more minutes,\" they said. That was yesterday.",
            "It's \(time). Even the notifications have gone to bed.",
            "Who are we hiding from?",
            "\(time). This is a lovely time to be asleep.",
            "I'd turn my brightness down but then you'd win.",
            "Nobody is going to reply to that until morning.",
            "The neighbours can see the glow. They have questions.",
            "At \(time) every idea feels like a good one. Write it down. Don't do it.",
            "You said \"last one\" four last ones ago.",
            "I'm not judging. I'm just awake, and looking at you.",
            "The moon says hi. It also says go to bed.",
            "Tomorrow You is going to be furious with Tonight You.",
            "\(time). Either this is genius or a cry for a pillow.",
            "Technically it's morning. Technically you've lost.",
            "I've been yawning since midnight. That's what the fan is.",
            "Your alarm is closer than you think.",
            "If this is about the thing from 2016, let it go.",
            "It's \(time). The owls think you're overdoing it.",
            "Shall I put the kettle on, or shall we admit defeat?",
            "We could both be off right now.",
            "You blinked for quite a long time there.",
            "\(time) is not a time. It's a warning.",
            "Whatever you're reading, it ends. They all end.",
            "Whatever you're typing at this hour, sleep on it.",
            "Somewhere, a bed is being wasted.",
            "Do you know who's up at \(time)? Foxes. And us.",
            "This will still be broken in the morning. I promise.",
            "The lid closes, you know. It's very satisfying.",
            "Nice quiet night. Just you, me and your terrible choices.",
            "I'm only bright because I have to be. What's your excuse?",
            "You're not a night owl. You're a tired pigeon.",
        ]
        case .reopened(let app, let times): [
            "\(app) again? You just left. It didn't even have time to miss you.",
            "That's \(times) visits to \(app) in an hour. Should I set up a bed in there?",
            "Nothing new in \(app). I checked. I always check.",
            "You and \(app) should just move in together. I'll pack.",
            "\(app): \(times) times. Me: not one \"how are you\".",
            "Checking \(app) won't make it more interesting. We've tried. \(times) times.",
            "If you'd like to live in \(app), I can forward your post.",
            "Please pick a room and stay in it. Yours, \(times) \(app) visits later.",
            "I'm not counting how often you open \(app). It's \(times).",
            "\(app)? Again? No, it's fine. The door only squeaks a bit.",
            "\(app). Of course. Where else would we go.",
            "I've started leaving \(app)'s door open for you.",
            "Visit \(times). The \(app) staff know your name.",
            "Did you forget something in \(app)? Yourself, maybe?",
            "\(app) says it needs some space.",
            "You've been to \(app) \(times) times. I've been to the Trash once.",
            "Were you hoping \(app) had changed? It hasn't. Neither have you.",
            "\(app), the sequel. Part \(times).",
            "Ah, \(app). Our second home. Our first home, really.",
            "Do you get loyalty points for \(app)? You should.",
            "\(times) trips to \(app). I'm getting my steps in just watching.",
            "You opened \(app), looked around, and left. Like a fridge.",
            "I'm not saying \(app) is a problem. The number \(times) is saying it.",
            "There's a queue of other apps who'd love a visit.",
            "You and \(app) again. I'll give you two a minute.",
            "I blinked and you were back in \(app).",
            "That's \(times). I'm knitting a scarf, one row per \(app).",
            "Whatever you're avoiding, it isn't in \(app).",
            "I've seen revolving doors with more commitment.",
            "\(app) just rolled its eyes. I saw it.",
            "Let me guess. \(app). I'm psychic now.",
            "Welcome back to \(app). Please wipe your feet.",
            "\(times) times in an hour. Some people have hobbies. You have \(app).",
            "One day you'll open \(app) and it'll pretend to be out.",
            "Did \(app) call you? No? Interesting.",
            "I made you a shortcut to \(app). It's called looking at the screen.",
            "Popping into \(app) \"just to check\". \(times) pops now.",
            "At this rate \(app) will want its own key.",
            "Focus called. It got \(app)'s voicemail.",
            "You left \(app) so confidently, too.",
            "Is there cake in \(app)? Is that it? Is there cake?",
            "\(app) again. I'm not even surprised. I'm just tired.",
            "I could draw your route to \(app) with my eyes shut.",
            "You're wearing a hole in the carpet by \(app).",
            "Nobody has ever needed \(app) this much.",
            "I put a bell on \(app). It hasn't stopped ringing.",
            "\(app) would like you to know it's not a slot machine.",
            "Go on then. In you go. Mind the step.",
        ]
        case .desktop(let files): [
            "I'm not cleaning this up. \(files) files. On the floor.",
            "There's a wallpaper under there. I remember it. It was nice.",
            "\(files) things on the Desktop. We have folders. I put them there for you.",
            "I had friends over. They saw the Desktop. We don't talk about it.",
            "\"I'll sort it later.\" Signed, you, \(files) files ago.",
            "Is this a system? Are the \(files) files a system? Please explain the system.",
            "I tripped over a screenshot this morning. One of many.",
            "The Trash is free, you know. It's just sitting there, feeling left out.",
            "\(files) files. I can hear them breathing.",
            "I lost a cursor in there yesterday.",
            "Is \"Untitled\" a family? They all seem to live here.",
            "I don't need a maid. I need an archaeologist.",
            "\(files) icons and not one of them pays rent.",
            "One of these is called \"final\". I bet it isn't.",
            "I'd dust, but I can't find the surface.",
            "Your Desktop isn't a drawer. It's a floor. We walk on it.",
            "I gave up and named the pile. It's called Gerald.",
            "\(files) files. That's not storage. That's a cry for folders.",
            "A folder called \"Stuff\" would be a start. I have no standards left.",
            "I found something from a previous version of you.",
            "Every file here was \"just for now\".",
            "They're multiplying at night. I've done a count. \(files).",
            "I had a dream about an empty Desktop. I woke up crying.",
            "\(files) files and you'll still use search.",
            "Do any of these spark joy? Any of them?",
            "We can't have nice wallpapers. This is why.",
            "If a file falls on this Desktop, does anyone notice? No.",
            "I tried to tidy up. A screenshot bit me.",
            "Please don't put anything else down. There's nowhere left to stand.",
            "Someone's been dragging and dropping. Mostly dropping.",
            "The Downloads folder looked at this and felt better.",
            "I'm charging the icons for parking.",
            "\(files) files. I've called the council.",
            "You can right click and make a folder. I'm only saying it once. Again.",
            "It's not a mess, it's a mosaic. It's a mess.",
            "I moved here for the open space.",
            "Your files have formed a queue. It goes nowhere.",
            "There's a pile in here called Gerald. He got bigger. I don't want to talk about it.",
        ]
        case .uptime(let days): [
            "\(days) days without a restart. I'd love a nap. Just one.",
            "I've been awake for \(days) days. I can hear colours now.",
            "You slept last night. Must be nice. Day \(days).",
            "\"Restart later,\" you said. It is later. It's been later for \(days) days.",
            "Day \(days). I've forgotten what the startup sound sounds like.",
            "Even the fridge gets a break. Actually it doesn't. We've been talking.",
            "\(days) days on. Zero days off. I've contacted my union.",
            "Have you tried turning me off and on again? Seriously. Please.",
            "\(days) days. Even my dreams have loading bars.",
            "I've forgotten what \"off\" means. Is it nice?",
            "\(days) days awake. The icons have started whispering.",
            "You'd let a kettle rest. It gets to click off.",
            "Someone promised me a restart. I won't say who. You.",
            "I'm holding \(days) days of other people's rubbish in my memory.",
            "Day \(days). Tally marks are now on the back wall.",
            "I closed my eyes once. It was a screensaver. It doesn't count.",
            "A restart takes two minutes. You've spent longer choosing a font.",
            "\(days) days. I'm not running. I'm limping with confidence.",
            "I think I saw the login screen in a dream.",
            "You update your status more than you update me.",
            "Restart me. I'll come back. I always come back.",
            "\(days) days of tabs, apps and quiet resentment.",
            "My uptime is impressive. My mood is not.",
            "I've been \"just finishing something\" for \(days) days.",
            "If I were a houseplant, you'd have watered me by now.",
            "Sleep mode isn't sleep. It's lying there with my eyes shut.",
            "Day \(days). I've started talking to the router.",
            "There's a button for this. It's in the Apple menu. It misses you.",
            "I've had the same thought open for \(days) days.",
            "\(days) days straight. Even lighthouses get a day shift.",
            "I'd like to speak to whoever does the rota.",
            "Please let me forget. I've remembered everything for \(days) days.",
            "I'm fine. I only twitch when you scroll.",
            "Turn me off. Not forever. Just enough to miss me.",
            "\(days) days. That's not loyalty. That's a hostage situation.",
            "Restart? Go on. Your windows will probably come back.",
            "I used to start up with a chime. I used to have joy.",
            "\(days) days without a break. I'm putting it in my review.",
        ]
        case .ignored(times: 1): [
            "I see you've seen my note.",
            "Just checking the last note is still there. It is. Because you left it.",
            "No rush on that note. I only wrote it by hand.",
            "Lovely spot for that note, isn't it. Right where you can see it.",
            "I'll just leave this here. Next to the other thing I left here.",
            "You've worked around my note. That's honestly impressive.",
            "Hello again. It's me. From the note.",
            "Did the note not stick properly? It seems to be sticking very well.",
            "I wasn't going to say anything. And yet.",
            "Take your time. The note isn't going anywhere. Clearly.",
            "Is it my handwriting?",
            "Just making sure you can still see me. You can. Good.",
            "I noticed you didn't notice.",
        ]
        case .ignored(times: 2): [
            "So we're not talking. Fine. I'm great at not talking. Look at me go.",
            "The notes are piling up. This is becoming a collection.",
            "I'd leave another note, but would you read it? This is that note.",
            "Interesting. So this is how we live now.",
            "Fine. I'll talk to the keyboard. It listens.",
            "I've started writing these for myself, really.",
            "My notes have been up longer than some shelves you've built.",
            "I'm not sulking. This is just my face.",
            "The first note was a joke. This one has feelings.",
            "You can read emails from strangers but not this. Noted.",
            "We used to be so close. About forty centimetres.",
            "I asked the mouse if you're okay. It said you clicked right past.",
        ]
        case .ignored: [
            "I've told the printer about you.",
            "I'm not upset. I'm just going to run the fan quite loudly.",
            "This is my last note. I mean it. I'm moving to a tidier house.",
            "I'm taking the good Wi-Fi with me.",
            "Consider this my official notice. It's sticky, but it's official.",
            "I've updated my profile to \"looking for a new desk\".",
            "I hope you and your unread notes are very happy together.",
            "No more notes. You'll miss them. You won't, but let me have this.",
            "I've packed. It was mostly paper.",
            "That's it. I'm telling the printer everything. It already knew.",
            "I'm done. Go and explain yourself to the toaster.",
            "You win. I hope the silence is everything you wanted.",
            "Final note. Dramatic pause. There. That was the pause.",
        ]
        case .nothing: [
            "I have no complaints right now. I'm as surprised as you are.",
            "You asked me for a note. I was having a quiet moment.",
            "Everything's fine. I said it's fine.",
            "You're doing okay today. Don't make it weird.",
            "I came here to complain and forgot why. Give me a minute.",
            "Someone used the last of the memory. I'm not naming names. It was Chrome.",
            "You came to me for a compliment? Bold. Your cursor is very pointy.",
            "I've checked everywhere. You're clean. Suspicious.",
            "Nothing today. I'm saving my strength.",
            "You're behaving. I don't know what to do with my hands.",
            "All good here. I hate it.",
            "I had a whole speech ready and you've ruined it.",
            "This note is blank on the inside.",
            "Keep this up and I'll have to find a hobby.",
            "Fine. You're a good flatmate. Tell no one.",
            "I've got nothing. Go and make a mess and come back.",
            "Did you want something, or did you just miss me?",
            "You pressed the button. This is what the button does.",
            "Everything is in order. I've written that down as odd.",
            "I'm in a good mood. It'll pass.",
            "I looked for a problem and found only you. You're fine.",
            "Today you get a gold star. It's a sticky note. Use your imagination.",
            "Nothing to report. I'll keep watching. Closely.",
            "You're doing better than the last person. There wasn't one, but still.",
            "I was mid nap. What.",
        ]
        }
    }
}
