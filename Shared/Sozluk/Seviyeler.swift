import Foundation

/// Sözlükteki her öğenin CEFR seviyesi: `ingilizce | seviye` (A2, B1, B1+, B2, C1). A1 öğeler sözlükte yok.
/// Kelimeler: Oxford 3000 / Oxford 5000 seviyeleri (yoksa CEFR-J). B1 kelimeler sıklıklarına göre ikiye
/// ayrıldı: daha sık olan yarısı B1 (Pre-intermediate), daha seyrek olan yarısı B1+ (Intermediate).
/// Kalıp ve cümleler: anlamın ve kalıbın zorluğuna göre elle verildi.
/// Listede olmayan öğe (ör. kullanıcının kendi listesindeki yeni bir satır) seviyesiz sayılır, sadece "Karışık"ta gelir.
extension WordLevel {
    static let levelsText = """
    rent | B1
    furniture | A2
    carpet | A2
    curtain | B1+
    mirror | A2
    roof | A2
    stair | A2
    fence | B1+
    gate | A2
    lock | A2
    alarm | B1+
    bin | A2
    trash | B1+
    laundry | B2
    fridge | A2
    oven | A2
    sink | B1+
    shelf | B1+
    drawer | A2
    pillow | B1+
    blanket | B2
    towel | A2
    household | B2
    domestic | B2
    habit | A2
    chore | B1
    tidy | A2
    mess | B1+
    dust | B1+
    sweep | B2
    wipe | C1
    fold | B1+
    hang | B1+
    repair | A2
    fix | A2
    switch | B1
    plug | C1
    wire | B2
    pipe | B1+
    heat | A2
    electricity | A2
    nap | B1+
    brush | A2
    pack | A2
    shade | B2
    candle | B2
    pot | B1+
    plate | A2
    pan | B1
    bowl | A2
    knife | A2
    spoon | A2
    snack | A2
    recipe | A2
    ingredient | B1+
    boil | A2
    fry | B1+
    bake | B1+
    slice | B1+
    pour | B1+
    mix | B1
    taste | A2
    flavor | B1+
    raw | B2
    fresh | A2
    oil | A2
    flour | B1+
    grain | B1+
    alcohol | B1
    tip | A2
    bite | B1+
    chew | B2
    swallow | B2
    feed | A2
    leftover | B1+
    vegetarian | B1+
    takeaway | A2
    store | A2
    grocery | B2
    purchase | B2
    receipt | B1+
    refund | B1+
    exchange | B1
    discount | B1
    sale | A2
    deal | A2
    bargain | B2
    brand | B1
    quality | A2
    item | A2
    package | B1
    delivery | B2
    deliver | B1
    stock | B2
    queue | B1+
    cart | A2
    luxury | B1
    worth | B1
    valuable | B1
    cash | A2
    coin | B1+
    credit | A2
    debt | B2
    loan | B2
    lend | A2
    borrow | A2
    owe | B2
    afford | B1+
    budget | B2
    fee | B2
    payment | B1
    salary | A2
    wage | B2
    income | B2
    expense | B2
    earn | A2
    save | A2
    waste | B1
    account | B1
    tax | B1
    insurance | B2
    pension | B2
    wealth | B2
    wealthy | B2
    poverty | B1
    currency | B1
    profit | B1
    invest | B1+
    finance | B2
    financial | B1
    fortune | B2
    clothing | A2
    outfit | B2
    suit | A2
    fit | A2
    size | A2
    belt | A2
    sleeve | B1+
    pocket | A2
    uniform | A2
    leather | B1
    wool | B1+
    fashion | A2
    fancy | B1+
    casual | B2
    tie | A2
    wrap | B2
    relationship | A2
    relative | B1
    couple | A2
    marriage | B1
    marry | A2
    wedding | A2
    divorce | B2
    pregnant | B2
    twin | A2
    childhood | B1+
    youth | B1
    elderly | B2
    generation | B1
    gentleman | B1+
    female | A2
    male | A2
    friendship | B1+
    stranger | B1+
    fellow | B2
    colleague | A2
    guest | A2
    host | B1
    resident | B2
    citizen | B2
    native | B1
    immigrant | B1+
    identity | B1
    personality | A2
    character | A2
    reputation | B2
    gossip | B1+
    rumor | A2
    invite | A2
    invitation | A2
    kiss | B1+
    hug | A2
    flirt | B1+
    belong | A2
    trust | B2
    respect | B1
    support | A2
    rely | B2
    depend | A2
    apologize | B1+
    forgive | B2
    blame | B2
    argue | A2
    argument | A2
    fight | A2
    quarrel | B2
    disagree | A2
    persuade | B1+
    convince | B1+
    encourage | B1
    promise | A2
    betray | C1
    tease | B1+
    bother | B1+
    annoy | B1+
    upset | B1+
    comfort | B2
    praise | B2
    admire | B1+
    impress | B2
    pretend | B1+
    secret | A2
    joke | A2
    laughter | A2
    smile | A2
    shout | A2
    scream | B2
    whisper | B2
    stare | B2
    wave | A2
    nod | C1
    shake | A2
    emotion | B1+
    emotional | B2
    mood | B1+
    happiness | B1+
    joy | B2
    delight | B2
    pleasure | B1+
    excitement | B1+
    excited | A2
    proud | B1+
    grateful | B1+
    relief | B2
    relieved | B1+
    calm | B1+
    lonely | B1+
    jealous | B1+
    anger | B2
    mad | B1+
    fear | A2
    scared | A2
    frighten | B1+
    terrified | B1+
    nervous | A2
    anxious | B2
    worried | A2
    stress | A2
    stressed | B1
    shock | B2
    surprise | A2
    ashamed | B2
    embarrassed | B1
    guilty | B1+
    regret | B2
    disappointed | B1
    satisfied | B1
    confused | A2
    curious | B2
    bored | A2
    tired | A2
    homesick | B1
    passion | B1+
    desire | B2
    wish | A2
    cry | A2
    tear | B2
    honest | B1+
    gentle | B1+
    polite | A2
    rude | A2
    selfish | B1+
    generous | B1+
    patient | A2
    lazy | A2
    brave | B1+
    shy | B1+
    confident | B1+
    confidence | B2
    smart | B1
    wise | B2
    clever | A2
    stupid | A2
    silly | B1+
    crazy | A2
    serious | A2
    strict | B2
    stubborn | B1+
    loyal | B2
    reliable | B1
    responsible | B1
    independent | A2
    aggressive | B2
    sensitive | B2
    evil | B2
    innocent | B1+
    keen | B1+
    attitude | B1+
    behave | A2
    behavior | A2
    manner | A2
    manners | A2
    talent | B1+
    ability | A2
    skin | A2
    finger | A2
    nail | B1+
    thumb | B2
    wrist | B2
    elbow | B2
    shoulder | A2
    chest | B1+
    breast | B2
    stomach | A2
    knee | A2
    ankle | A2
    lip | B1+
    tongue | B1+
    throat | B1+
    neck | A2
    brain | A2
    heart | A2
    blood | A2
    bone | A2
    muscle | B1
    nerve | B2
    breath | B1+
    breathe | B1+
    sweat | A2
    height | A2
    weight | A2
    weigh | B1+
    blind | B2
    deaf | B1+
    pale | B1+
    ill | A2
    illness | A2
    disease | A2
    pain | A2
    hurt | A2
    ache | B1+
    sore | B1+
    injury | A2
    injure | B1+
    wound | B2
    bleed | C1
    fever | B2
    cough | B1+
    flu | A2
    infection | B2
    virus | A2
    symptom | B1+
    medicine | A2
    pill | B2
    drug | A2
    treatment | B1
    treat | B1
    therapy | B2
    surgery | B2
    appointment | B1+
    emergency | B1
    ambulance | B2
    recover | B2
    heal | B2
    mental | B1
    physical | A2
    exhausted | B1
    cigarette | A2
    smoke | A2
    profession | B1+
    professional | A2
    employ | A2
    employee | A2
    employer | A2
    employment | B1
    unemployment | B1+
    hire | B1
    quit | B1+
    retire | B1+
    boss | A2
    manager | A2
    manage | A2
    management | B1
    staff | B1
    crew | B2
    assistant | A2
    secretary | A2
    director | A2
    executive | B2
    chief | B2
    chairman | B2
    senior | B2
    expert | A2
    specialist | B2
    lawyer | A2
    engineer | A2
    pilot | A2
    journalist | A2
    firm | B2
    industry | A2
    agency | B2
    client | B1
    conference | A2
    agenda | B2
    presentation | B1
    deadline | B2
    schedule | A2
    task | A2
    goal | A2
    target | A2
    aim | B1
    strategy | A2
    priority | B2
    responsibility | B1
    duty | B1
    effort | B1
    achieve | A2
    achievement | B1+
    succeed | A2
    fail | A2
    failure | B2
    promotion | B2
    experience | A2
    apply | A2
    application | B1
    candidate | B1
    qualification | B1+
    contract | B2
    sign | A2
    shift | B1
    overtime | B1
    trade | B1
    competition | A2
    competitor | B1+
    commercial | B1
    advertise | A2
    advertisement | A2
    ad | B1
    campaign | B1
    launch | B2
    produce | A2
    production | B1
    supply | B1
    demand | B2
    negotiate | B2
    organize | A2
    organization | A2
    union | B1
    committee | B2
    council | B2
    volunteer | B1
    charity | A2
    education | A2
    pupil | B2
    graduate | B1
    degree | A2
    professor | A2
    lecture | A2
    assignment | B1+
    essay | A2
    grade | B1
    score | A2
    pass | A2
    revise | B1+
    memorize | B1
    knowledge | A2
    research | A2
    experiment | A2
    laboratory | B1
    scientific | B1
    theory | B1
    mathematics | A2
    vocabulary | A2
    pronounce | A2
    accent | B2
    translate | B1+
    definition | B1
    instruction | A2
    explanation | A2
    concentrate | B1+
    attention | A2
    error | A2
    progress | A2
    level | A2
    technology | A2
    device | A2
    software | B1
    app | A2
    install | B2
    update | B1
    download | A2
    upload | B1
    file | B1
    folder | A2
    data | A2
    web | A2
    network | A2
    connection | B1
    connect | A2
    signal | B1
    battery | B1
    charge | B1
    screen | A2
    click | B1
    link | A2
    search | A2
    browse | B1
    scroll | A2
    password | B2
    user | A2
    profile | A2
    comment | A2
    stream | B1
    subscribe | B1
    notification | B1
    digital | A2
    electronic | A2
    virtual | B2
    keyboard | B1
    printer | A2
    print | A2
    scan | B1
    copy | A2
    paste | A2
    delete | A2
    crash | B2
    bug | B1
    restart | A2
    hack | B1
    security | B1
    privacy | B1+
    setting | B1
    feature | A2
    version | B1
    format | B2
    tool | A2
    access | B1
    available | A2
    automatic | B2
    engine | A2
    cable | B2
    monitor | B2
    document | A2
    reply | A2
    respond | A2
    attach | B1+
    forward | A2
    request | A2
    confirm | B1
    cancel | B2
    register | B2
    summary | B1
    summarize | B1+
    draft | B2
    edit | B2
    chapter | B1
    signature | B2
    label | B1
    reference | B1
    record | A2
    official | B1
    formal | A2
    informal | A2
    permission | A2
    permit | B2
    requirement | B2
    district | B2
    neighborhood | B1
    region | A2
    urban | B2
    rural | B2
    downtown | A2
    square | A2
    corner | A2
    block | B1
    tower | A2
    bridge | A2
    gallery | A2
    castle | A2
    pub | A2
    cafe | A2
    pharmacy | A2
    prison | A2
    court | B1
    location | B1
    locate | B1+
    direction | A2
    distance | A2
    nearby | B2
    entrance | B1+
    exit | B2
    crowd | A2
    crowded | A2
    noise | A2
    noisy | A2
    route | A2
    path | B1
    highway | B2
    vehicle | A2
    van | A2
    truck | A2
    motor | B2
    fuel | B1
    gas | A2
    tank | B2
    passenger | A2
    transport | A2
    platform | A2
    fare | B2
    aircraft | B2
    airline | A2
    boarding | A2
    luggage | B1+
    border | B1
    customs | B1+
    abroad | A2
    tour | A2
    tourism | A2
    accommodation | B1
    reservation | B1
    resort | B2
    tent | B1+
    guide | A2
    arrival | B1+
    depart | B1+
    delay | B2
    cross | A2
    straight | A2
    lost | A2
    sail | A2
    port | B1
    rush | B2
    nature | A2
    environment | A2
    climate | A2
    temperature | A2
    forecast | B2
    storm | A2
    wind | A2
    cloud | A2
    fog | A2
    freeze | B1+
    wet | A2
    dry | A2
    flood | B1+
    earthquake | B1+
    disaster | A2
    shine | B1+
    sunset | B1+
    shadow | B2
    sky | A2
    earth | A2
    planet | A2
    universe | B2
    ocean | A2
    coast | A2
    sand | B1+
    lake | A2
    valley | A2
    hill | A2
    desert | A2
    forest | A2
    wood | A2
    wooden | A2
    rock | C1
    stone | A2
    soil | B1
    seed | B1
    root | B2
    leaf | B1+
    branch | B1
    grass | A2
    crop | B2
    pet | A2
    creature | B2
    species | B2
    wild | A2
    wing | B1+
    tail | B1+
    shell | B1
    hunt | B1+
    energy | A2
    solar | B2
    pollution | A2
    recycle | A2
    plastic | A2
    metal | A2
    steel | B2
    iron | B1
    silver | A2
    gold | A2
    coal | B1+
    liquid | B1
    solid | B1
    headline | B1+
    media | A2
    broadcast | B2
    channel | B1
    society | A2
    social | A2
    community | A2
    public | A2
    private | B1
    population | A2
    government | A2
    politics | B1
    political | B1
    politician | B1+
    president | A2
    minister | B2
    election | B1
    vote | B1
    elect | B2
    law | A2
    legal | B1
    illegal | B1
    policy | B1
    freedom | B2
    justice | B2
    crime | A2
    criminal | A2
    steal | A2
    thief | A2
    murder | B1+
    arrest | B1+
    victim | B1+
    witness | B2
    evidence | A2
    violence | B2
    violent | B1+
    attack | A2
    war | A2
    army | A2
    soldier | A2
    military | B2
    weapon | B1+
    gun | A2
    battle | B1
    enemy | B1+
    peace | A2
    protest | B1+
    issue | B1
    crisis | B2
    economy | B1
    economic | B1
    religion | B1
    religious | B1
    cultural | B1
    tradition | A2
    traditional | A2
    custom | B1
    ceremony | B1+
    nation | B1
    national | A2
    international | A2
    global | B1
    foreign | A2
    royal | B1
    king | A2
    queen | A2
    survey | A2
    statistic | B1+
    entertainment | B1
    series | A2
    episode | B1
    season | A2
    scene | A2
    comedy | A2
    horror | B1+
    drama | A2
    plot | B1
    ending | A2
    spoiler | B1
    audience | A2
    performance | B1
    perform | A2
    musical | A2
    instrument | A2
    tune | B2
    voice | A2
    portrait | B1+
    designer | A2
    creative | A2
    novel | A2
    fiction | A2
    poem | B1+
    author | A2
    celebrate | A2
    gift | A2
    prize | A2
    award | A2
    athlete | A2
    coach | A2
    champion | B1+
    league | B2
    tournament | B2
    beat | A2
    defeat | B2
    victory | B2
    winner | A2
    opponent | B2
    rival | B2
    fan | A2
    supporter | B1+
    training | A2
    race | B1
    ski | A2
    golf | A2
    realize | A2
    recognize | A2
    notice | A2
    remind | B1+
    recall | B2
    suppose | A2
    assume | B2
    expect | A2
    wonder | B1
    doubt | B1
    suspect | B2
    consider | A2
    decision | A2
    choice | A2
    select | B2
    intend | B1+
    predict | A2
    estimate | B2
    calculate | B2
    count | A2
    measure | B1
    judge | B1
    ignore | B1+
    focus | A2
    identify | A2
    discover | A2
    explore | B1
    investigate | B1+
    examine | B1+
    observe | B2
    determine | B1
    define | B1
    interpret | B2
    evaluate | B2
    assess | B2
    analyze | B1+
    mention | A2
    suggest | A2
    recommend | A2
    advise | B1+
    warn | B1+
    complain | A2
    complaint | B1+
    admit | B1+
    deny | B2
    insist | B2
    claim | B1
    announce | B1+
    declare | B2
    express | A2
    discussion | A2
    debate | B2
    communicate | A2
    communication | B1
    contact | B1
    inform | B2
    remark | B2
    quote | B1
    swear | B2
    chat | A2
    refuse | A2
    reject | B1+
    accept | A2
    approve | B2
    appreciate | B1+
    greet | A2
    allow | A2
    avoid | A2
    prevent | A2
    protect | A2
    arrange | A2
    attempt | B2
    continue | A2
    develop | A2
    construct | B2
    destroy | A2
    damage | B1
    burn | A2
    collapse | B2
    survive | B1+
    rescue | B2
    escape | B1+
    hide | A2
    reveal | B2
    replace | A2
    remove | A2
    contain | A2
    involve | A2
    consist | B1+
    combine | B1+
    divide | B1+
    split | B2
    separate | A2
    attend | A2
    participate | B1
    possess | B2
    gain | B2
    obtain | B2
    acquire | B2
    receive | A2
    provide | A2
    offer | A2
    serve | A2
    handle | B2
    solve | A2
    solution | A2
    settle | B2
    resolve | B2
    maintain | B2
    remain | B1
    reach | A2
    approach | B2
    enter | A2
    lead | A2
    accompany | B2
    gather | B1+
    collect | A2
    pick | A2
    grab | B2
    hold | A2
    lift | A2
    drop | A2
    pull | A2
    push | A2
    press | B1
    throw | A2
    catch | A2
    hit | A2
    kick | B1+
    knock | A2
    shoot | B1+
    touch | A2
    bend | B1+
    lean | B2
    roll | B1
    slide | B2
    slip | B2
    rise | A2
    raise | A2
    lay | B1+
    rest | B1
    stretch | B2
    float | B2
    flow | B1
    spread | B1
    empty | A2
    shut | A2
    cover | A2
    stick | B1
    drag | B2
    load | B2
    pile | B2
    mark | A2
    display | B2
    transfer | B2
    convert | B2
    transform | B2
    alter | B2
    modify | B2
    adapt | B2
    adjust | B2
    expand | B1
    extend | B2
    increase | A2
    decrease | B2
    reduce | A2
    decline | B2
    affect | A2
    influence | B1
    cause | A2
    lead to | A2
    occur | B1
    appear | A2
    disappear | A2
    emerge | B2
    exist | A2
    seem | A2
    smell | A2
    suffer | B1+
    struggle | B2
    hesitate | B2
    tend | B1+
    deserve | B2
    bet | B2
    risk | B1
    dare | B2
    threaten | B2
    harm | B2
    accuse | B2
    punish | B1
    reward | B2
    entertain | B1+
    amaze | B1+
    inspire | B2
    motivate | B1+
    attract | B1+
    satisfy | B2
    confuse | B1+
    disturb | B2
    interrupt | B1
    hurry | A2
    cope | B2
    require | B1
    lack | B1
    ensure | B2
    guarantee | B2
    prove | B1+
    defend | B2
    resist | B2
    oppose | B2
    compete | A2
    challenge | B1
    encounter | B2
    pursue | B2
    seek | B2
    establish | B2
    found | B2
    operate | B2
    function | B1
    conduct | B2
    release | B1
    publish | A2
    invent | A2
    sort | A2
    rank | B2
    rate | A2
    represent | B1
    indicate | B1
    refer | A2
    relate | B1+
    reflect | B1
    imply | B2
    emphasize | B2
    highlight | B1+
    illustrate | B2
    demonstrate | B2
    submit | B2
    enable | B2
    expose | B2
    preserve | B2
    retain | B2
    reserve | B2
    consume | B1+
    import | B1
    export | B1
    promote | B1
    contribute | B2
    donate | B1+
    assist | B1
    aid | B2
    cooperate | B1+
    commit | B1+
    abandon | B2
    dismiss | B2
    ban | B1+
    forbid | B1+
    impose | B2
    govern | B2
    dominate | B2
    control | A2
    command | B2
    urge | B2
    justify | B2
    qualify | B1+
    vary | B2
    differ | B1+
    mind | A2
    bury | B1+
    dig | B1
    detect | B2
    capture | B2
    trap | B1+
    melt | B1
    flash | B2
    able | A2
    unable | B1
    capable | B2
    impossible | A2
    necessary | A2
    essential | B1
    vital | B2
    crucial | B2
    helpful | A2
    useless | B2
    practical | B1
    suitable | B1
    appropriate | B2
    proper | B1
    acceptable | B2
    reasonable | B2
    fair | A2
    equal | B1
    excellent | A2
    brilliant | A2
    incredible | A2
    extraordinary | B2
    impressive | B1+
    attractive | A2
    pleasant | B1+
    lovely | A2
    awful | A2
    horrible | B1+
    safe | A2
    secure | B2
    certain | A2
    aware | B1
    familiar | B1+
    strange | A2
    odd | B1+
    weird | B2
    unusual | A2
    ordinary | A2
    normal | A2
    typical | A2
    usual | A2
    regular | A2
    rare | B1
    unique | B2
    particular | A2
    specific | A2
    general | A2
    major | A2
    minor | B2
    basic | B1
    simple | A2
    complex | B1
    complicated | B2
    clear | A2
    obvious | B1+
    exact | A2
    accurate | B2
    actual | B2
    original | A2
    pure | B2
    plain | B2
    whole | A2
    entire | B2
    total | B1
    single | A2
    double | A2
    plenty | B1+
    various | B1
    several | A2
    multiple | B2
    numerous | B2
    huge | A2
    enormous | A2
    massive | B2
    vast | B2
    giant | B1+
    tiny | B1+
    broad | B2
    wide | A2
    narrow | A2
    deep | A2
    shallow | B2
    thick | A2
    thin | A2
    heavy | A2
    sharp | B1
    smooth | B1
    rough | B1+
    soft | A2
    tough | B2
    loose | B2
    tight | B1
    loud | A2
    silent | B1+
    bright | A2
    alive | A2
    dead | A2
    asleep | A2
    rapid | B2
    sudden | B1+
    immediate | B1
    urgent | B2
    temporary | B2
    permanent | B2
    constant | B2
    steady | B2
    stable | B2
    current | B1
    recent | A2
    ancient | A2
    former | B2
    previous | B1
    initial | B2
    last | A2
    individual | A2
    human | A2
    medical | A2
    chemical | B1
    electric | A2
    technical | B1
    visual | B2
    romantic | B1+
    classic | B2
    classical | A2
    historical | B1
    effective | B1
    efficient | B2
    successful | A2
    powerful | B1
    weak | A2
    severe | B2
    intense | B2
    extreme | A2
    dramatic | B2
    critical | B2
    significant | B2
    relevant | B2
    fundamental | B2
    potential | B2
    likely | A2
    unlikely | B1+
    apparent | B2
    flexible | B2
    consistent | B2
    comfortable | A2
    convenient | B1+
    upper | B2
    lower | B2
    inner | B2
    internal | B2
    external | B2
    central | B1
    remote | B1
    environmental | B1
    daily | A2
    annual | B2
    moral | B2
    civil | B2
    nuclear | B1
    industrial | B2
    academic | B1
    educational | B1
    corporate | B2
    competitive | B1
    conservative | B2
    contemporary | B2
    actually | A2
    basically | B2
    absolutely | B1
    definitely | A2
    certainly | A2
    possibly | B1
    perhaps | A2
    apparently | B2
    obviously | B1+
    clearly | A2
    seriously | B1+
    honestly | B1+
    exactly | A2
    totally | B1
    completely | A2
    entirely | B2
    fully | B2
    truly | B2
    rather | A2
    fairly | B1+
    extremely | A2
    highly | B1
    slightly | B1
    somewhat | B2
    nearly | A2
    almost | A2
    hardly | B1+
    barely | B2
    mostly | A2
    mainly | B1+
    largely | B2
    partly | B2
    especially | A2
    particularly | B1
    specifically | B1
    generally | B1
    normally | A2
    typically | B1
    frequently | B1
    occasionally | B2
    rarely | B1+
    forever | B1
    regularly | B1+
    constantly | B2
    immediately | A2
    suddenly | A2
    rapidly | B2
    slowly | A2
    gradually | B2
    quietly | A2
    easily | A2
    carefully | A2
    badly | A2
    properly | B1
    perfectly | B1+
    successfully | B1
    directly | B1
    personally | B1+
    recently | A2
    currently | B1
    previously | B1
    originally | B1
    initially | B2
    eventually | B1
    finally | A2
    ultimately | B2
    meanwhile | B1+
    instead | A2
    otherwise | B2
    anyway | A2
    indeed | B1
    alone | A2
    apart | B1+
    ahead | B1
    anywhere | A2
    somewhere | A2
    nowhere | A2
    elsewhere | B2
    everywhere | A2
    unfortunately | A2
    luckily | A2
    hopefully | B2
    surely | B1+
    naturally | B1+
    already | A2
    yet | A2
    lately | B2
    although | A2
    though | B1
    despite | B1
    unless | B1
    whether | B1
    while | A2
    whereas | B2
    since | A2
    therefore | B1
    thus | B2
    furthermore | B2
    moreover | B2
    nevertheless | B2
    besides | B2
    whenever | B1+
    wherever | B2
    either | A2
    neither | A2
    nor | B1
    except | A2
    unlike | B1+
    within | B1
    throughout | B1
    beyond | B2
    among | A2
    against | A2
    per | A2
    via | B2
    plus | B1
    phase | B2
    decade | B1+
    occasion | B1+
    session | B2
    pace | B2
    speed | A2
    timing | B2
    amount | A2
    quantity | A2
    bit | A2
    bunch | B2
    dozen | B2
    percentage | B1
    average | A2
    maximum | B2
    minimum | B2
    majority | B2
    minority | B2
    range | B1
    variety | A2
    scale | B2
    length | B1
    depth | B2
    inch | B2
    volume | B2
    extent | B2
    view | A2
    purpose | A2
    intention | B1+
    belief | B1+
    faith | B2
    principle | B2
    concept | B2
    philosophy | B2
    perspective | B2
    sense | A2
    memory | A2
    imagination | B2
    intelligence | B1
    insight | B2
    impression | B1+
    expectation | B2
    dream | A2
    vision | B2
    image | A2
    truth | B1
    reality | B1
    proof | B2
    mystery | B1
    magic | B1
    spirit | B1
    soul | B2
    concentration | B2
    concern | B2
    condition | A2
    circumstance | B2
    state | A2
    status | B2
    position | A2
    case | A2
    incident | B2
    accident | A2
    adventure | A2
    opportunity | A2
    chance | A2
    luck | A2
    danger | A2
    threat | B2
    safety | B1
    protection | B2
    trouble | A2
    difficulty | B1+
    conflict | B2
    pressure | B1
    effect | A2
    impact | B1
    consequence | B1+
    outcome | B2
    reaction | B1
    response | A2
    development | B1
    improvement | B1
    growth | B1
    movement | A2
    trend | B1+
    pattern | A2
    process | A2
    procedure | B2
    method | A2
    technique | B1
    system | A2
    structure | A2
    standard | B1
    option | A2
    alternative | A2
    possibility | A2
    advantage | A2
    benefit | A2
    disadvantage | B1+
    fault | B2
    weakness | B2
    strength | B1
    power | A2
    force | B1
    balance | B1
    limit | B1
    edge | B1
    surface | B1
    shape | A2
    side | A2
    top | A2
    bottom | A2
    middle | A2
    center | A2
    background | A2
    gap | A2
    zone | B2
    track | A2
    symbol | A2
    service | A2
    facility | B2
    equipment | A2
    material | A2
    resource | B1
    source | A2
    property | B1
    possession | A2
    stuff | B1
    leadership | B2
    leader | A2
    hero | A2
    master | B2
    speaker | A2
    listener | A2
    critic | B2
    criticism | B2
    criticize | B2
    editor | B1
    poet | B1+
    poetry | B1
    literature | B1
    tale | B2
    journal | B1
    exhibition | B1+
    studio | B1
    architecture | A2
    landscape | B2
    atmosphere | B1+
    silence | B2
    tone | B2
    beauty | B1
    appearance | A2
    death | A2
    cancer | B2
    agreement | B1
    arrangement | A2
    commitment | B2
    obligation | B2
    proposal | B2
    propose | B2
    recommendation | B1
    investment | B2
    fund | B2
    grant | B2
    sponsor | B2
    estate | B2
    department | A2
    institution | B2
    association | B2
    sector | B2
    consumer | B1
    producer | B1+
    servant | B1+
    guard | B1
    prisoner | B1+
    trial | B2
    revolution | B2
    shelter | B2
    sample | B1
    category | B1
    unit | A2
    element | B1
    factor | A2
    aspect | B2
    value | B1
    importance | B1
    content | B1
    context | A2
    theme | B1
    term | A2
    expression | A2
    introduction | A2
    conclusion | B1
    outline | B2
    passage | B2
    sequence | B2
    column | A2
    sheet | A2
    tape | B1
    stamp | A2
    chain | B1
    string | B1
    net | B1
    frame | B1
    layer | B1
    angle | B2
    curve | B2
    slope | B2
    cycle | A2
    trick | B1+
    shot | B2
    pitch | B2
    panel | B2
    mission | B2
    objective | B2
    initiative | B2
    reduction | B2
    loss | B1
    active | A2
    adopt | B2
    brief | B2
    cell | B2
    chip | A2
    discipline | B2
    further | A2
    figure | A2
    low | A2
    less | A2
    react | A2
    simply | B1
    unknown | B2
    overall | B2
    round | A2
    mixture | B1+
    preparation | B2
    discovery | A2
    operation | B1
    agent | B1
    approximately | B1
    construction | B2
    investigation | B2
    deeply | B2
    heavily | B1+
    primary | B1
    get dressed | A2
    brush your teeth | A2
    make the bed | A2
    do the dishes | A2
    do the laundry | A2
    take out the trash | A2
    clean up | A2
    tidy up | A2
    put away | A2
    turn on | A2
    turn off | A2
    turn up | B1
    turn down | B1+
    plug in | A2
    fall asleep | A2
    stay up | B1
    oversleep | B1
    run late | B1
    on time | A2
    in time | B1
    day off | A2
    eat out | A2
    grab a bite | B1+
    order in | B1
    run out of | B1
    try on | A2
    pay for | A2
    pay back | B1
    on sale | A2
    out of stock | B1
    pick up | A2
    drop off | B1
    split the bill | B1
    my treat | B1
    for here or to go | A2
    help yourself | A2
    a waste of money | B1
    worth it | B1
    rip off | B2
    save up | B1
    make money | A2
    make ends meet | B2
    get along | B1
    hang out | A2
    catch up | B1
    keep in touch | B1
    get in touch | B1
    call back | A2
    hang up | B1
    break up | B1
    make up | B1+
    fall in love | A2
    ask out | B1
    go out | A2
    show up | B1
    look after | A2
    take care of | A2
    look up to | B1+
    count on | B1+
    let down | B1+
    stand up for | B1+
    put up with | B2
    get on someone's nerves | B2
    tell off | B1+
    talk into | B2
    bring up | B1+
    point out | B1
    find out | A2
    figure out | B1
    make sense | B1
    make sure | A2
    make a decision | A2
    make a mistake | A2
    make fun of | B1
    make friends | A2
    keep a secret | A2
    tell the truth | A2
    tell a lie | A2
    change your mind | A2
    pay attention | A2
    give advice | A2
    say goodbye | A2
    say hi | A2
    by the way | A2
    to be honest | B1
    in my opinion | A2
    as far as I know | B1
    you know | A2
    I mean | A2
    kind of | B1
    sort of | B1
    no way | A2
    come on | A2
    never mind | B1
    no worries | A2
    my bad | B1
    fair enough | B1+
    take care | A2
    long time no see | A2
    what's up | A2
    how come | B1
    so far | B1
    no idea | A2
    sure thing | B1
    after all | B1
    at least | A2
    at first | A2
    at last | B1
    in fact | B1
    of all time | B1
    for sure | A2
    for good | B1+
    for a while | A2
    once in a while | B1
    all of a sudden | B1
    in a hurry | A2
    on purpose | B1
    by accident | B1
    by myself | A2
    as soon as possible | A2
    in the end | B1
    on the other hand | B1
    such as | B1
    according to | B1
    instead of | B1
    because of | A2
    thanks to | B1
    in case | B1
    as well | A2
    even though | B1
    as long as | B1
    so that | B1
    rather than | B1+
    no matter what | B1+
    in addition | B1
    in advance | B1
    up to you | A2
    fill out | A2
    sign up | A2
    log in | A2
    log out | A2
    set up | B1
    back up | B1
    look up | A2
    print out | A2
    write down | A2
    hand in | B1
    go over | B1
    carry on | B1
    work out | B1
    deal with | B1
    get back to | B1
    keep up | B1
    catch up on | B1+
    put off | B1+
    call off | B1+
    take over | B1+
    take part in | B1
    run a business | B1
    work from home | A2
    take notes | A2
    meet a deadline | B1+
    get the hang of | B2
    by heart | B1
    in charge of | B1
    out of order | A2
    up to date | B1
    out of date | B1
    on the way | A2
    in a meeting | A2
    on vacation | A2
    get on | A2
    get off | A2
    get in | A2
    get out | A2
    check in | A2
    check out | B1
    take off | B1
    set off | B1+
    get lost | A2
    look around | A2
    get back | A2
    get home | A2
    give someone a ride | A2
    pull over | B1+
    slow down | A2
    speed up | B1
    break down | B1
    traffic jam | A2
    rush hour | B1
    round trip | A2
    one way | A2
    on foot | A2
    far from | A2
    close to | A2
    calm down | A2
    cheer up | B1
    freak out | B1+
    give up | A2
    hold on | A2
    look forward to | B1
    get over | B1+
    get used to | B1
    be used to | B1
    feel like | B1
    can't stand | B1
    be into | B1
    be fed up with | B1+
    be worried about | A2
    be afraid of | A2
    be proud of | A2
    be good at | A2
    be bad at | A2
    be about to | B1
    be supposed to | B1
    have to | A2
    had better | B1
    would rather | B1
    used to | A2
    in a good mood | A2
    in a bad mood | A2
    out of breath | B1
    under the weather | B2
    in shape | B1
    get better | A2
    get worse | A2
    get sick | A2
    get tired | A2
    get angry | A2
    get married | A2
    get ready | A2
    take it easy | B1
    take your time | B1
    take a break | A2
    take a look | A2
    take a picture | A2
    take place | B1
    have fun | A2
    have a good time | A2
    have no idea | A2
    lose your temper | B2
    lose weight | A2
    put on weight | B1
    burst into tears | B2
    run into | B1+
    come across | B2
    come up with | B1+
    end up | B1+
    turn out | B1+
    go on | A2
    come on in | A2
    go ahead | B1
    watch out | A2
    look out | A2
    hurry up | A2
    shut up | B1
    keep going | A2
    keep an eye on | B1+
    get rid of | B1
    throw away | A2
    give back | A2
    give away | B1
    try out | B1
    sort out | B1+
    mess up | B1+
    run away | A2
    grow up | A2
    move in | A2
    move out | A2
    pass away | B1
    How have you been? | A2
    What have you been up to? | B1
    It was nice talking to you. | A2
    How was your weekend? | A2
    What do you do for a living? | B1
    How's it going? | A2
    Not bad, thanks. | A2
    I'm doing great. | A2
    Have a good weekend. | A2
    Say hi to your family. | A2
    Welcome back! | A2
    Make yourself at home. | B1
    It's been a long time. | A2
    What's new? | A2
    Can you give me a hand? | B1
    Can you do me a favor? | B1
    Could you say that again? | A2
    Could you speak more slowly? | A2
    What does this word mean? | A2
    How do you say this in English? | A2
    Do you mind if I sit here? | B1
    Can I ask you something? | A2
    Let me know if you need anything. | A2
    I really appreciate it. | B1
    Thanks for everything. | A2
    I owe you one. | B1+
    Don't mention it. | B1
    It's my pleasure. | B1
    Could you pass me the salt? | A2
    Can I borrow your pen? | A2
    Is it okay if I open the window? | A2
    I'm sorry I'm late. | A2
    Sorry to bother you. | B1
    It was my fault. | A2
    I didn't mean to. | B1
    It's not a big deal. | B1
    Don't worry about it. | A2
    It doesn't matter. | A2
    Something's wrong with my phone. | A2
    It doesn't work. | A2
    I lost my wallet. | A2
    I can't find my keys. | A2
    I'm stuck in traffic. | B1
    My phone is about to die. | B1+
    That's not what I meant. | B1
    I agree with you. | A2
    That's a good idea. | A2
    That makes sense. | B1
    It depends. | B1
    Sounds good. | A2
    That sounds great! | A2
    I can't believe it! | A2
    Are you serious? | A2
    Are you kidding me? | B1
    That's too bad. | A2
    Good for you! | B1
    Well done! | A2
    That's amazing! | A2
    I don't care. | A2
    I don't mind. | A2
    It's up to you. | B1
    I have no idea. | A2
    I changed my mind. | A2
    That's not fair! | A2
    I knew it! | A2
    Me neither. | A2
    I'm just kidding. | B1
    Let's see. | A2
    It's not worth it. | B1
    That's the point. | B1+
    Are you free tonight? | A2
    What are you doing this weekend? | A2
    Let's meet at six. | A2
    I'll be there in ten minutes. | A2
    I'm on my way. | A2
    I'll be right back. | A2
    Let's do it again sometime. | B1
    Maybe next time. | A2
    I'm running late. | B1
    We're going to be late. | A2
    There's no rush. | B1
    I'll let you know. | A2
    Keep me posted. | B2
    It's getting late. | A2
    I'm busy right now. | A2
    When are you leaving? | A2
    How long does it take? | A2
    Is it far from here? | A2
    I'll pick you up at eight. | A2
    I'm starving. | B1
    I'll have the same. | A2
    Can we get the check, please? | A2
    Could I have some water? | A2
    This is delicious! | A2
    I'm full. | A2
    Do you have this in a smaller size? | A2
    Can I pay by card? | A2
    I'm just looking. | A2
    Keep the change. | B1
    Is breakfast included? | A2
    I'd like to make a reservation. | A2
    Excuse me, where is the restroom? | A2
    I think we're lost. | A2
    Can you show me on the map? | A2
    Which bus goes downtown? | A2
    Is this seat taken? | B1
    My flight is delayed. | B1
    I have a reservation. | A2
    What time is check-out? | A2
    Can you call me a taxi? | A2
    It's just around the corner. | B1
    Go straight and turn left. | A2
    I don't feel well. | A2
    I have a headache. | A2
    I think I'm getting sick. | B1
    I need to see a doctor. | A2
    I'm so happy for you! | A2
    I'm proud of you. | A2
    I'm in a hurry. | A2
    I'm so stressed out. | B1
    Don't give up. | A2
    Everything will be fine. | A2
    Take care of yourself. | A2
    Get well soon. | A2
    Bless you! | B1
    I'll send you an email. | A2
    Did you get my message? | A2
    I'm working from home today. | A2
    Let's take a short break. | A2
    Can we talk later? | A2
    I'll get back to you. | B1+
    Can you send me the link? | A2
    The internet is down. | B1
    What's the Wi-Fi password? | A2
    Have you tried restarting it? | B1
    I didn't get that. | B1
    Let me think about it. | A2
    I'm working on it. | B1
    I did my best. | A2
    Practice makes perfect. | B1
    affection | C1
    compassion | C1
    curiosity | C1
    eager | C1
    reluctant | C1
    frustrated | C1
    frustrating | C1
    frustration | C1
    thrilled | C1
    grief | C1
    guilt | C1
    misery | C1
    distress | C1
    rage | C1
    outrage | C1
    contempt | C1
    embarrassment | C1
    optimism | C1
    cynical | C1
    skeptical | C1
    humble | C1
    loyalty | C1
    dignity | C1
    conscience | C1
    wit | C1
    thoughtful | C1
    supportive | C1
    dedicated | C1
    competent | C1
    decisive | C1
    cautious | C1
    hostile | C1
    vicious | C1
    obsession | C1
    obsess | C1
    temper | B2
    prejudice | C1
    stereotype | C1
    idiot | C1
    nonsense | C1
    well-being | C1
    exaggerate | C1
    postpone | C1
    overlook | C1
    overwhelm | C1
    reassure | C1
    resemble | C1
    persist | C1
    endure | C1
    tolerate | C1
    compromise | C1
    concede | C1
    confront | C1
    conceal | C1
    disclose | C1
    retrieve | C1
    resume | C1
    renew | C1
    expire | C1
    upgrade | C1
    notify | C1
    congratulate | C1
    applaud | C1
    boast | C1
    collaborate | C1
    compensate | C1
    supervise | C1
    interfere | C1
    neglect | C1
    provoke | C1
    undermine | C1
    weaken | C1
    diminish | C1
    shrink | C1
    soak | C1
    drown | C1
    vanish | C1
    fade | C1
    linger | C1
    haunt | C1
    stumble | C1
    crawl | C1
    creep | C1
    glance | C1
    gaze | C1
    sigh | C1
    shrug | C1
    grin | C1
    yell | C1
    slam | C1
    smash | C1
    snap | C1
    squeeze | C1
    toss | C1
    grip | C1
    rip | C1
    skip | C1
    seize | C1
    grasp | C1
    devise | C1
    strive | C1
    thrive | C1
    flourish | C1
    sustain | C1
    revive | C1
    enrich | C1
    enroll | B2
    indulge | C1
    tempt | C1
    blend | C1
    stir | C1
    bless | C1
    devastate | C1
    stun | C1
    surrender | C1
    flee | C1
    retreat | C1
    discard | C1
    dispose | C1
    leak | C1
    drain | C1
    disrupt | C1
    tighten | C1
    twist | C1
    reverse | C1
    absurd | C1
    bizarre | C1
    peculiar | C1
    ironic | C1
    vague | C1
    subtle | C1
    explicit | C1
    straightforward | C1
    elaborate | C1
    authentic | C1
    genuine | B2
    exceptional | C1
    superb | C1
    terrific | C1
    tremendous | C1
    immense | C1
    vibrant | C1
    striking | C1
    intriguing | C1
    compelling | C1
    appealing | C1
    thought-provoking | C1
    meaningful | C1
    worthwhile | C1
    handy | C1
    costly | C1
    fragile | C1
    delicate | C1
    vulnerable | C1
    fatal | C1
    toxic | C1
    harsh | C1
    brutal | C1
    fierce | C1
    chronic | C1
    imminent | C1
    upcoming | C1
    timely | C1
    lengthy | C1
    endless | C1
    countless | C1
    minimal | C1
    excess | C1
    sheer | C1
    mere | C1
    mutual | C1
    occasional | C1
    moderate | C1
    rational | C1
    irrelevant | C1
    inappropriate | C1
    inadequate | C1
    mandatory | C1
    exclusive | C1
    renowned | C1
    notorious | C1
    legendary | C1
    eternal | C1
    invisible | C1
    intact | C1
    robust | C1
    mature | C1
    dumb | C1
    gross | C1
    halfway | C1
    seemingly | C1
    supposedly | C1
    presumably | C1
    undoubtedly | C1
    frankly | C1
    thankfully | C1
    readily | C1
    utterly | C1
    merely | C1
    solely | C1
    seldom | C1
    simultaneously | C1
    nonetheless | C1
    regardless | C1
    whatsoever | C1
    namely | C1
    meantime | C1
    dilemma | C1
    burden | C1
    breakthrough | C1
    breakdown | C1
    setback | C1
    chaos | C1
    clash | C1
    dispute | C1
    flaw | C1
    hint | C1
    glimpse | C1
    motive | C1
    sake | C1
    odds | C1
    stake | C1
    peak | C1
    horizon | C1
    outlook | C1
    legacy | C1
    heritage | C1
    landmark | C1
    landlord | C1
    tenant | C1
    rental | C1
    spouse | C1
    companion | C1
    youngster | C1
    infant | C1
    mentor | C1
    amateur | C1
    pioneer | C1
    rebel | C1
    recipient | C1
    subscription | C1
    bonus | C1
    allowance | C1
    premium | C1
    surplus | C1
    remainder | C1
    handful | C1
    chunk | C1
    gear | C1
    storage | C1
    backup | C1
    browser | C1
    spam | C1
    newsletter | C1
    memo | C1
    query | C1
    reminder | C1
    maintenance | C1
    hazard | C1
    caution | C1
    remedy | C1
    dose | C1
    outbreak | C1
    trauma | C1
    meditation | C1
    workout | C1
    appetite | C1
    funeral | C1
    miracle | C1
    revenge | C1
    sacrifice | C1
    privilege | C1
    courtesy | C1
    consent | C1
    suspicion | C1
    likelihood | C1
    momentum | C1
    scope | C1
    niche | C1
    mainstream | C1
    spotlight | C1
    sensation | C1
    sentiment | C1
    clarity | C1
    precision | C1
    ritual | C1
    glory | C1
    triumph | C1
    quest | C1
    thread | C1
    patch | C1
    surveillance | C1
    beat around the bush | C1
    hit the nail on the head | C1
    on the fence | C1
    the last straw | C1
    once in a blue moon | C1
    a piece of cake | B2
    break the ice | B2
    cut corners | C1
    get out of hand | C1
    go the extra mile | C1
    in the long run | B2
    keep me in the loop | B2
    on the same page | B2
    play it by ear | C1
    pull someone's leg | C1
    sleep on it | C1
    take it with a grain of salt | C1
    the bottom line | C1
    up in the air | C1
    a blessing in disguise | C1
    call it a day | B2
    get cold feet | C1
    jump to conclusions | C1
    let the cat out of the bag | C1
    miss the boat | C1
    no strings attached | C1
    out of the blue | B2
    over the moon | C1
    see eye to eye | C1
    speak of the devil | C1
    the elephant in the room | C1
    under pressure | B2
    a long shot | C1
    by the book | C1
    cut to the chase | C1
    hang in there | B2
    hit the road | B2
    in hindsight | C1
    keep a low profile | C1
    learn the ropes | C1
    make up your mind | B1+
    off the record | C1
    on second thought | B2
    rule of thumb | C1
    take for granted | C1
    the tip of the iceberg | C1
    to make matters worse | C1
    turn a blind eye | C1
    word of mouth | C1
    at the end of the day | B2
    bite off more than you can chew | C1
    I'm swamped with work. | C1
    It's not my cup of tea. | C1
    I couldn't care less. | C1
    It slipped my mind. | C1
    I'll take your word for it. | C1
    That rings a bell. | C1
    I'm all ears. | C1
    It's on the tip of my tongue. | C1
    Let's agree to disagree. | C1
    I'm not in the mood. | B1+
    You can't have it both ways. | C1
    It's easier said than done. | C1
    Better late than never. | B2
    I didn't see that coming. | B2
    Don't get me wrong. | B2
    It's a long story. | B1+
    I'll keep that in mind. | B1+
    It's not the end of the world. | B2
    I've had enough. | B1+
    That's beside the point. | C1
    It goes without saying. | C1
    Let's get down to business. | B2
    I'm having second thoughts. | C1
    You've got a point there. | B2
    I can't make head or tail of it. | C1
    Let's play it safe. | C1
    It's worth a shot. | B2
    I'm running out of patience. | C1
    The sooner, the better. | B2
    Every cloud has a silver lining. | C1
    """
}
