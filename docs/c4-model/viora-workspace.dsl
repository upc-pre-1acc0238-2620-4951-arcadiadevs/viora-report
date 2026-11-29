workspace "Viora" "Software architecture for mitigating olive alternate bearing in southern Peru." {
    !impliedRelationships false
    model {
        visitor = person "Visitor" "Evaluates Viora's value proposition, plans and mobile application downloads."
        producer = person "Olive Producer" "Manages olive plots, records field samples and harvests, carries out crop-load regulation and asks the field assistant."
        manager = person "Cooperative Technical Manager" "Supervises member plots by sector, prioritises technical assistance, sponsors members and plans collective olive intake."

        viora = softwareSystem "Viora" "Mobile platform for olive alternate-bearing mitigation: crop-load assessment, timely thinning advice, agroclimatic alerts, an AI field assistant, harvest settlement and cooperative intake planning." {
            tags "Viora"

            landing = container "Landing Page" "Presents Viora, subscription plans, the product videos and the mobile app download links." "Vite; HTML5, CSS3, JavaScript" {
                tags "Website"
            }

            native = container "Android Application" "Producer-focused application. Plots, offline sampling, thinning advice, phenology, agroclimatic and critical alerts, field assistant, harvest settlement and subscription." "Kotlin, Jetpack Compose; Android" {
                tags "MobileApp"
                group "Navigation" {
                    nNavigation = component "App Navigation" "Routes the producer by session and app links." "Navigation Compose" "Compact"
                }
                group "Screens" {
                    nHomeUi = component "Home and Assistant UI" "Focused plot, alerts and the daily summary." "Compose / ViewModel" "Compact"
                    nPlotsUi = component "Plots and Logbook UI" "Plot registration and field notes." "Compose / ViewModel" "Compact"
                    nFieldUi = component "Field Work UI" "Sampling, thinning advice and alerts." "Compose / ViewModel" "Compact"
                    nHarvestUi = component "Harvest Settlement UI" "Harvest settlement and dossiers." "Compose / ViewModel" "Compact"
                    nAccountUi = component "Account and Subscription UI" "Account, plans and code redemption." "Compose / ViewModel" "Compact"
                }
                group "Use Cases" {
                    nUseCases = component "Feature Use Cases" "One use case per feature action." "Kotlin / Hilt" "Compact"
                }
                group "Platform Adapters" {
                    nMap = component "Plot Map Adapter" "Map rendering and polygon editing." "Mapbox SDK" "Compact"
                    nCheckout = component "Hosted Checkout Coordinator" "Opens the payment checkout." "Custom Tabs" "Compact"
                }
                group "Data" {
                    nRepositories = component "Feature Repositories" "Feature data and cache refresh." "Coroutines / Flow" "Compact"
                    nLocal = component "Local Data Access" "Room DAOs and pending records." "Room" "Compact"
                    nApiClient = component "Backend API Client" "REST calls and token refresh." "Retrofit / OkHttp" "Compact"
                    nSession = component "Session Manager" "Session and protected tokens." "DataStore" "Compact"
                }
                group "Background Work" {
                    nWorkers = component "Background Workers" "Uploads pending data; checks alerts." "WorkManager" "Compact"
                    nNotifications = component "Notification Publisher" "Critical alert notifications." "NotificationCompat" "Compact"
                }
            }

            cross = container "Cross-platform Application" "Cooperative technical manager-focused application. License and sponsorship codes, members, sectors, territorial risk, sector alerts, caliber ranges and intake projection." "Flutter, Dart" {
                tags "MobileApp"
                group "Navigation" {
                    cNavigation = component "App Navigation" "Tabs and license gate." "go_router" "Compact"
                }
                group "Screens" {
                    cHome = component "Home UI" "Valley traffic light and visits." "Flutter / Cubit" "Compact"
                    cRisk = component "Territorial Risk UI" "Sectors, risk and sector alerts." "Flutter / Cubit" "Compact"
                    cIntake = component "Intake UI" "Intake forecast and caliber ranges." "Flutter / Cubit" "Compact"
                    cMembers = component "Members and Codes UI" "Members and activation codes." "Flutter / Cubit" "Compact"
                    cAccount = component "Account and License UI" "Account and license activation." "Flutter / Cubit" "Compact"
                }
                group "Use Cases" {
                    cUseCases = component "Feature Use Cases" "One use case per feature action." "Dart / get_it" "Compact"
                }
                group "Platform Adapters" {
                    cMap = component "Sector Map Adapter" "Sector and plot maps." "Mapbox SDK" "Compact"
                }
                group "Data" {
                    cRepositories = component "Feature Repositories" "Cooperative data and offline fallback." "Dart" "Compact"
                    cSnapshots = component "Offline Snapshot Store" "Last copy of each view." "Drift" "Compact"
                    cApiClient = component "Backend API Client" "REST calls and token refresh." "http" "Compact"
                    cSession = component "Session Manager" "Session and protected tokens." "flutter_secure_storage" "Compact"
                }
            }

            nativeDb = container "Android Local Database" "Caches plot data, assistant answers and daily summaries, and queues samples, settlements and field notes pending synchronisation." "SQLite, Room" {
                tags "Database"
            }
            crossDb = container "Cross-platform Local Database" "Keeps the license and the last copy of the cooperative views for offline reading." "SQLite, Drift" {
                tags "Database"
            }

            api = container "Backend API" "Modular monolith with one bounded context per module: IAM, profiles, subscription, orchard, telemetry (with the virtual node simulator), phenology, thinning, settlement, territory and assistant." "Java 21, Spring Boot, Spring AI; REST / OpenAPI" {
                tags "Backend"
                rest = component "REST Controllers" "Validate requests, resolve the user from the JWT and dispatch commands and queries to each bounded context; documented with OpenAPI." "Spring MVC / springdoc"
                iam = component "Identity and Access" "Sign-up, email verification, sign-in, JWT issuing and rotation, password recovery and app deep links." "Spring Security / Java; IAM"
                profiles = component "Profile Management" "Maintains personal details, country and validated contact information." "Spring / Java; Profiles"
                subscription = component "Subscription and Licensing" "Plans and entitlements, Mercado Pago checkout and webhooks, cooperative licenses, encrypted activation codes, redemption with data-sharing consent." "Spring / Java; Subscription"
                orchard = component "Orchard and Plot Management" "Plots with GeoJSON, variety and tree density, authorised access and the producer's field notes." "Spring / Java; Orchard"
                telemetry = component "Agroclimatic Telemetry" "Simulates the virtual plot nodes, imports hourly weather and forecasts, and raises frost and warmth alerts on schedule." "Spring / Java; Telemetry"
                phenology = component "Phenology and Bearing Analytics" "Harvest history and alternate-bearing index, winter chill, phenological calendar and phase date adjustments." "Spring / Java; Phenology"
                thinning = component "Thinning Advisory" "Sampling rounds with fruit caliber, sustainable crop-load calculation, prescriptions and execution against the biological window." "Spring / Java; Thinning"
                settlement = component "Harvest Settlement and Reporting" "Campaign settlements with discarded olives and sealed agronomic dossiers in PDF." "Spring / Java; Settlement, OpenPDF"
                territory = component "Territorial Intelligence" "Sectors, member plots with their member code, risk traffic light, sector alerts, caliber ranges and the intake projection with graded confidence." "Spring / Java; Territory"
                assistant = component "Field Assistant" "Answers producer questions and builds the scheduled daily summary from templates; a language model only rephrases them." "Spring AI / Java; Assistant"
                persistence = component "Persistence Adapters" "Used by every bounded context: one JPA repository per aggregate, and each context reads and writes only its own records." "Spring Data JPA"
            }

            db = container "Viora Database" "Stores accounts, plots, samples, telemetry and weather provenance, prescriptions, harvests, licenses, sponsorships, sectors, caliber ranges and assistant summaries." "PostgreSQL" {
                tags "Database"
            }
        }

        mapbox = softwareSystem "Mapbox" "External mapping service for visualising and delimiting olive plots and cooperative sectors." {
            tags "External"
        }
        weather = softwareSystem "Open-Meteo" "External weather service providing historical hourly weather data and forecasts." {
            tags "External"
        }
        payment = softwareSystem "Mercado Pago" "External payment service for individual producer subscriptions." {
            tags "External"
        }
        llm = softwareSystem "Groq" "External language model service (OpenAI-compatible API) that rephrases the field assistant's answers and daily summaries." {
            tags "External"
        }
        mail = softwareSystem "Brevo" "External transactional email service for email verification and account recovery." {
            tags "External"
        }

        # System context
        visitor -> viora "Explores the landing page, plans and app downloads"
        producer -> viora "Uses the Android application to record samples and harvests; reviews advice, alerts and the daily summary; asks the assistant"
        manager -> viora "Uses the cross-platform application to sponsor members; reviews territorial risk, sector alerts and intake projections"
        viora -> mapbox "Requests maps to locate, visualise and delimit plots and sectors"
        viora -> weather "Retrieves weather data for winter chill assessment and agroclimatic monitoring"
        viora -> payment "Initiates subscription payments and verifies payment status"
        payment -> viora "Notifies payment status changes"
        viora -> llm "Requests natural-language rephrasing of assistant answers"
        viora -> mail "Requests verification and password recovery emails"

        # Containers
        visitor -> landing "Reads product information" "HTTPS"
        producer -> native "Records field work, reviews advice and alerts, asks the assistant"
        manager -> cross "Reviews member plots, sector risk and intake"
        native -> nativeDb "Reads cache; queues pending field data" "Room / SQL"
        cross -> crossDb "Reads and saves offline copies" "Drift / SQL"
        native -> api "Authenticates, syncs field data in background and uses domain services" "HTTPS / JSON; JWT"
        cross -> api "Authenticates and reads cooperative services" "HTTPS / JSON; JWT"
        api -> db "Reads and writes domain data" "SQL / JDBC; TLS"
        native -> mapbox "Loads and delimits plot maps" "HTTPS"
        cross -> mapbox "Loads sector and plot maps" "HTTPS"
        native -> payment "Opens hosted subscription checkout" "HTTPS / browser"
        api -> weather "Retrieves hourly history and forecasts" "HTTPS / JSON"
        api -> llm "Rephrases assistant answers and daily summaries" "HTTPS / JSON; OpenAI-compatible API"
        api -> payment "Creates checkout; verifies payments" "HTTPS / JSON"
        payment -> api "Notifies payment changes" "HTTPS / signed webhook"
        api -> mail "Requests verification and recovery emails" "HTTPS / JSON"

        # Android Application components
        producer -> nNavigation "Uses the app" "Touch"
        nNavigation -> nHomeUi "Opens"
        nNavigation -> nPlotsUi "Opens"
        nNavigation -> nFieldUi "Opens"
        nNavigation -> nHarvestUi "Opens"
        nNavigation -> nAccountUi "Opens"
        nHomeUi -> nUseCases "Uses"
        nPlotsUi -> nUseCases "Uses"
        nFieldUi -> nUseCases "Uses"
        nHarvestUi -> nUseCases "Uses"
        nAccountUi -> nUseCases "Uses"
        nPlotsUi -> nMap "Edits polygons"
        nMap -> mapbox "Loads maps" "HTTPS / Mapbox SDK"
        nAccountUi -> nCheckout "Starts checkout"
        nCheckout -> nUseCases "Checks payment"
        nCheckout -> payment "Opens checkout" "HTTPS / Custom Tabs"
        nUseCases -> nRepositories "Reads and writes"
        nUseCases -> nWorkers "Schedules"
        nUseCases -> nSession "Updates session"
        nWorkers -> nRepositories "Syncs pending data"
        nWorkers -> nNotifications "Publishes alerts"
        nRepositories -> nLocal "Caches"
        nRepositories -> nApiClient "Requests"
        nLocal -> nativeDb "Reads and writes" "Room / SQL"
        nApiClient -> nSession "Reads tokens"
        nApiClient -> api "Calls REST API" "HTTPS / JSON; JWT"

        # Cross-platform Application components
        manager -> cNavigation "Uses the app" "Touch"
        cNavigation -> cHome "Opens"
        cNavigation -> cRisk "Opens"
        cNavigation -> cIntake "Opens"
        cNavigation -> cMembers "Opens"
        cNavigation -> cAccount "Opens"
        cHome -> cUseCases "Uses"
        cRisk -> cUseCases "Uses"
        cIntake -> cUseCases "Uses"
        cMembers -> cUseCases "Uses"
        cAccount -> cUseCases "Uses"
        cRisk -> cMap "Draws sectors"
        cMap -> mapbox "Loads maps" "HTTPS / Mapbox SDK"
        cUseCases -> cRepositories "Reads and writes"
        cUseCases -> cSession "Updates session"
        cRepositories -> cApiClient "Requests"
        cRepositories -> cSnapshots "Saves offline copies"
        cSnapshots -> crossDb "Reads and writes" "Drift / SQL"
        cApiClient -> cSession "Reads tokens"
        cApiClient -> api "Calls REST API" "HTTPS / JSON; JWT"

        # Backend API components
        nApiClient -> rest "Sends commands, queries and sync batches" "HTTPS / JSON; JWT"
        cApiClient -> rest "Sends queries and cooperative commands" "HTTPS / JSON; JWT"
        rest -> iam "Authenticates; validates JWT and roles"
        rest -> profiles "Manages profiles"
        rest -> subscription "Manages plans, checkout, licenses and codes"
        rest -> orchard "Manages plots and field notes"
        rest -> telemetry "Reads weather, readings and alerts"
        rest -> phenology "Reads chill, bearing index and calendar"
        rest -> thinning "Submits samplings; reads advice; confirms execution"
        rest -> settlement "Settles campaigns; downloads dossiers"
        rest -> territory "Manages sectors; reads risk, alerts and intake; replaces caliber ranges"
        rest -> assistant "Asks questions; reads the daily summary"
        payment -> subscription "Notifies payment changes" "HTTPS / signed webhook"
        subscription -> payment "Creates checkout; verifies payments" "HTTPS / JSON"
        iam -> mail "Requests verification and recovery emails" "HTTPS / JSON"
        telemetry -> weather "Imports hourly history and forecasts" "HTTPS / JSON"
        phenology -> weather "Reads archived temperatures" "HTTPS / JSON"
        assistant -> llm "Rephrases answers and daily summaries" "HTTPS / JSON; Spring AI OpenAI client"
        thinning -> orchard "Checks plot access and tree attributes" "ACL facade"
        thinning -> phenology "Reads floral potential and the biological window" "ACL facade"
        phenology -> telemetry "Reads qualified hourly temperatures" "ACL facade"
        settlement -> phenology "Publishes settled campaign yield" "ACL facade"
        territory -> subscription "Checks licenses, sponsorships and consent" "ACL facade"
        territory -> orchard "Reads member plots and geometry" "ACL facade"
        territory -> thinning "Reads crop load, samplings and caliber" "ACL facade"
        territory -> telemetry "Reads agroclimatic alerts" "ACL facade"
        assistant -> thinning "Reads advice and the thinning window" "ACL facade"
        assistant -> telemetry "Reads alerts and weather" "ACL facade"
        assistant -> phenology "Reads chill and the calendar" "ACL facade"
        subscription -> profiles "Reads the member producer's contact" "ACL facade"
        iam -> persistence "Reads and writes owned records"
        profiles -> persistence "Reads and writes owned records"
        subscription -> persistence "Reads and writes owned records"
        orchard -> persistence "Reads and writes owned records"
        telemetry -> persistence "Reads and writes owned records"
        phenology -> persistence "Reads and writes owned records"
        thinning -> persistence "Reads and writes owned records"
        settlement -> persistence "Reads and writes owned records"
        territory -> persistence "Reads and writes owned records"
        assistant -> persistence "Reads and writes owned records"
        persistence -> db "Reads and writes domain data" "SQL / JDBC; TLS"

        # Deployment
        deploymentEnvironment "Validation" {
            deploymentNode "Visitor device" "" "Android / iOS / desktop OS" {
                browser = infrastructureNode "Web Browser" "Requests and renders the landing page resources." "HTTPS-capable browser"
            }
            deploymentNode "Vercel" "" "Vercel" {
                deploymentNode "Static site hosting" "" "Vercel static hosting / CDN" {
                    landingInstance = containerInstance landing
                }
            }
            deploymentNode "Firebase" "" "Firebase" {
                firebase = infrastructureNode "Firebase App Distribution" "Distributes the signed producer and manager APKs to the tester groups, with separate app registrations and invitation links." "Firebase App Distribution" {
                    tags "Distribution"
                }
            }
            deploymentNode "Producer Android device" "" "Android" {
                deploymentNode "Android application sandbox" "" "Android runtime" {
                    nativeInstance = containerInstance native
                    nativeDbInstance = containerInstance nativeDb
                }
            }
            deploymentNode "Manager Android device" "" "Android" {
                deploymentNode "Flutter application sandbox" "" "Flutter engine / Android runtime" {
                    crossInstance = containerInstance cross
                    crossDbInstance = containerInstance crossDb
                }
            }
            deploymentNode "Render" "" "Render" {
                deploymentNode "Backend Web Service" "Auto-deploys the main branch." "Docker / Java 21 runtime / Spring Boot" {
                    apiInstance = containerInstance api
                }
            }
            deploymentNode "Filess.io" "" "Filess.io" {
                deploymentNode "PostgreSQL service" "" "PostgreSQL 15" {
                    dbInstance = containerInstance db
                }
            }
            deploymentNode "Mapbox cloud" "" "SaaS" {
                softwareSystemInstance mapbox
            }
            deploymentNode "Mercado Pago cloud" "" "Payment platform / test mode" {
                softwareSystemInstance payment
            }
            deploymentNode "Brevo cloud" "" "SaaS" {
                softwareSystemInstance mail
            }
            deploymentNode "Open-Meteo cloud" "" "SaaS" {
                softwareSystemInstance weather
            }
            deploymentNode "Groq cloud" "" "SaaS" {
                softwareSystemInstance llm
            }

            browser -> landingInstance "Requests landing page resources" "HTTPS"
            firebase -> nativeInstance "Delivers the signed producer APK for installation and update" "HTTPS / APK"
            firebase -> crossInstance "Delivers the signed manager APK for installation and update" "HTTPS / APK"
        }
    }
    views {
        systemContext viora "VioraSystemContext" {
            title "Viora - System Context"
            description "People and external software systems interacting with Viora. Scope: olive alternate-bearing mitigation."
            include *
            autoLayout tb 350 160
        }
        container viora "VioraContainer" {
            title "Viora - Container Diagram"
            description "Complete Container view: applications, data stores, users and all external providers."
            include visitor producer manager landing native cross nativeDb crossDb api db mapbox weather llm payment mail
        }
        container viora "VioraContainerIntegrations" {
            title "Viora - Container Integrations"
            description "External connections of the same containers. Internal stores and users are shown in VioraContainer."
            include landing native cross api mapbox weather llm payment mail
            autoLayout tb 350 200
        }
        component api "VioraBackendComponents" {
            title "Viora - Backend API Components"
            description "One component per bounded context of the modular monolith and the REST interface; contexts collaborate through ACL facades. Every context persists through the persistence adapters, whose arrows are omitted for legibility."
            include *
            exclude "* -> persistence"
            autoLayout tb 300 200
        }
        component native "VioraAndroidComponents" {
            title "Viora - Android Application Components"
            description "Producer application by layer: navigation, screens by feature area, use cases, platform adapters, data access and background work."
            include *
        }
        component cross "VioraCrossPlatformComponents" {
            title "Viora - Cross-platform Application Components"
            description "Manager application by layer: navigation, screens by feature area, use cases, map adapter and data access."
            include *
        }
        deployment viora "Validation" "VioraDeployment" {
            title "Viora - Deployment (validation environment)"
            description "Where each container runs during the academic validation."
            include *
            autoLayout tb 300 200
        }
        styles {
            element "Website" {
                shape WebBrowser
                height 320
            }
            element "MobileApp" {
                shape MobileDevicePortrait
                width 430
                height 490
            }
            element "Container" {
                color #1463A5
                stroke #1463A5
            }
            element "Group" {
                color #1463A5
                stroke #1463A5
                fontSize 28
            }
            element "Component" {
                shape Component
                background #EFF6FC
                color #1463A5
                stroke #1463A5
            }
            element "Compact" {
                width 340
                height 190
                fontSize 22
            }
            element "Database" {
                shape Cylinder
                height 340
                background #EFF6FC
            }
            element "Backend" {
                shape Shell
                width 540
                height 310
                strokeWidth 5
            }
            element "Element" {
                shape RoundedBox
                background #ffffff
                color #344054
                stroke #667085
                strokeWidth 3
                width 420
                height 250
                fontSize 24
            }
            element "Person" {
                shape Person
                color #397146
                stroke #529957
                height 290
            }
            element "Viora" {
                color #1463A5
                stroke #1463A5
                strokeWidth 5
                width 520
                height 290
            }
            element "External" {
                color #9E3535
                stroke #B94A48
            }
            element "Infrastructure Node" {
                color #344054
                stroke #667085
            }
            element "Distribution" {
                background #FFF8E6
                color #A16B00
                stroke #C69214
            }
            relationship "Relationship" {
                color #667085
                thickness 3
                fontSize 22
                width 280
                routing Direct
            }
        }
    }
}
