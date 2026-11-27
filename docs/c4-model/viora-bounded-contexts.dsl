workspace "Viora - Bounded Contexts" "Component views of each bounded context of the Viora Backend API, built from the viora-platform code." {
    !impliedRelationships false
    model {
        viora = softwareSystem "Viora" "Mobile platform for olive alternate-bearing mitigation." {
            tags "Viora"

            native = container "Android Application" "Producer-focused application." "Kotlin, Jetpack Compose; Android" {
                tags "MobileApp"
            }
            cross = container "Cross-platform Application" "Cooperative technical manager-focused application." "Flutter, Dart" {
                tags "MobileApp"
            }
            db = container "Viora Database" "Each bounded context reads and writes only its own tables." "PostgreSQL" {
                tags "Database"
            }

            api = container "Backend API" "Modular monolith with one bounded context per module." "Java 21, Spring Boot, Spring AI; REST / OpenAPI" {
                tags "Backend"

                group "IAM" {
                    iamAuthController = component "AuthController" "Sign-up, email verification, sign-in, token refresh, sign-out and password reset endpoints." "Spring MVC controller"
                    iamResetLinkPage = component "PasswordResetLinkPageController" "Serves the password reset link that opens the mobile app." "Spring MVC controller"
                    iamSecurityFilter = component "BearerAuthorizationRequestFilter" "Validates the JWT of every request and resolves the user and role." "Spring Security filter"
                    iamRateLimit = component "AuthRequestRateLimitFilter" "Limits sign-in and verification attempts per account and address." "Servlet filter / in-memory limiter"
                    iamAccountCommands = component "UserAccountCommandService" "Signs up, verifies email, changes and resets passwords and deletes accounts; publishes account events." "Command service"
                    iamSessionCommands = component "UserSessionCommandService" "Opens, rotates and revokes sessions with their refresh tokens." "Command service"
                    iamQueries = component "UserAccountQueryService" "Reads user accounts by id and email." "Query service"
                    iamSessionsHandler = component "RevokeUserSessionsOnPasswordChangeEventHandler" "Revokes every session when the password changes." "Event handler"
                    iamTokens = component "BearerTokenService" "Issues and validates JWT access tokens and opaque refresh tokens." "JJWT / SecureRandom"
                    iamHashing = component "Argon2HashingService" "Hashes and verifies passwords and verification codes." "Argon2 (Bouncy Castle)"
                    iamCodes = component "SecureRandomVerificationCodeGenerator" "Generates the email verification codes." "SecureRandom"
                    iamEmail = component "BrevoTransactionalEmailAdapter" "Sends the verification and password reset emails." "HTTP client adapter"
                    iamCleanup = component "IamCleanupScheduler" "Discards unverified accounts and expired sessions." "Spring @Scheduled"
                    iamFacade = component "IamContextFacade" "Read-only facade of accounts and roles for other contexts." "ACL facade"
                    iamRepositories = component "IAM JPA Repositories" "User accounts and user sessions." "Spring Data JPA"
                }

                group "Profiles" {
                    profController = component "ProfileController" "Reads and updates the user profile and contact." "Spring MVC controller"
                    profCommands = component "ProfileCommandService" "Creates, updates and deletes profiles." "Command service"
                    profQueries = component "ProfileQueryService" "Reads profiles by user." "Query service"
                    profHandlers = component "Account Event Handlers" "Create the profile on sign-up and delete it when the account is discarded or deleted." "Event handlers"
                    profPhone = component "LibphonenumberAdapter" "Validates and normalises phone numbers by country." "Google libphonenumber"
                    profAcl = component "Profiles Outbound ACL" "ExternalIamService: reads the account of a profile." "ACL client"
                    profFacade = component "ProfileContextFacade" "Read-only facade of names and contact for other contexts." "ACL facade"
                    profRepositories = component "Profiles JPA Repositories" "Profiles." "Spring Data JPA"
                }

                group "Subscription" {
                    subProducerControllers = component "Subscription Controllers" "SubscriptionController, CheckoutReturnPageController, QuotaExtensionController and QuotaExtensionRedemptionController: plans, checkout and hectare extensions of the producer." "Spring MVC controllers"
                    subRedemptionControllers = component "Code Redemption Controllers" "CooperativeCodePreviewController, CooperativeCodeRedemptionController and DataSharingConsentController: the producer previews and redeems a sponsorship code with its consent." "Spring MVC controllers"
                    subManagerControllers = component "Cooperative License Controllers" "CooperativeLicenseController, ManagerCodeRedemptionController and InvitationCodeController: the manager activates the license and issues and revokes codes." "Spring MVC controllers"
                    subWebhook = component "PaymentNotificationController" "Receives the signed Mercado Pago payment notifications." "Spring MVC controller"
                    subSubscriptionCommands = component "SubscriptionCommandService" "Activates, renews and extends individual subscriptions; CheckoutService creates the payment." "Command services"
                    subLicenseCommands = component "CooperativeLicenseCommandService" "Activates the license with the manager code and manages seats and hectares." "Command services"
                    subCodeCommands = component "InvitationCodeCommandService" "Issues, shares and revokes encrypted invitation codes." "Command service"
                    subRedemptionCommands = component "CooperativeCodeRedemptionCommandService" "Redeems a code within the license quota and records the data-sharing consent." "Command services"
                    subQuotaCommands = component "QuotaExtensionCommandService" "Redeems hectare extension codes." "Command service"
                    subQueries = component "Subscription Query Services" "Subscriptions, licenses, codes, consents and quota extensions." "Query services"
                    subPolicies = component "Pricing and Extension Policies" "SubscriptionPricingPolicy and PlanExtensionPolicy." "Domain services"
                    subPayments = component "MercadoPagoGateway" "Creates the hosted checkout, verifies payments and authenticates webhooks." "HTTP client adapter"
                    subCipher = component "AesGcmInvitationCodeCipher" "Encrypts the invitation codes and generates them with SecureRandom." "AES-GCM"
                    subRateLimit = component "RedemptionRequestRateLimitFilter" "Limits code redemption attempts." "Servlet filter / in-memory limiter"
                    subHandlers = component "Account and License Event Handlers" "Release seats and licenses of deleted accounts and extend sponsored plans when a license renews." "Event handlers"
                    subAcl = component "Subscription Outbound ACL" "ExternalIamService, ExternalProfileService and ExternalOrchardService." "ACL clients"
                    subFacade = component "SubscriptionContextFacade" "Read-only facade of entitlements, licenses, sponsorships and consent." "ACL facade"
                    subRepositories = component "Subscription JPA Repositories" "Subscriptions, payment attempts, licenses, manager codes, invitation codes, consents and quota extensions." "Spring Data JPA"
                }

                group "Orchard" {
                    orcPlotController = component "PlotController" "Registers, updates, removes and restores plots." "Spring MVC controller"
                    orcFieldNoteController = component "FieldNoteController" "Records the field notes of a plot with their photos." "Spring MVC controller"
                    orcPlotCommands = component "PlotCommandService" "Validates and stores plots within the hectare quota; publishes plot events." "Command service"
                    orcFieldNoteCommands = component "FieldNoteCommandService" "Creates and removes field notes." "Command service"
                    orcQueries = component "Orchard Query Services" "PlotQueryService and FieldNoteQueryService." "Query services"
                    orcGeometry = component "CadastralGeometryService" "Validates the GeoJSON polygon and computes its area." "Domain service"
                    orcAccess = component "PlotAccessPolicy" "Checks that the plot belongs to the requesting producer." "Access policy"
                    orcAcl = component "Orchard Outbound ACL" "ExternalSubscriptionService: reads the producer's hectare quota." "ACL client"
                    orcFacade = component "OrchardContextFacade" "Read-only facade of plots, owners and geometry." "ACL facade"
                    orcRepositories = component "Orchard JPA Repositories" "Plots, field notes and their photos." "Spring Data JPA"
                }

                group "Telemetry" {
                    telControllers = component "Telemetry Controllers" "TelemetryController and IoTDeviceController: hourly readings, weekly trends and virtual nodes." "Spring MVC controllers"
                    telIncidentController = component "AgroclimaticIncidentController" "Lists, snoozes and dismisses agroclimatic alerts." "Spring MVC controller"
                    telForecastController = component "WeatherForecastController" "Seven-day forecast of a plot." "Spring MVC controller"
                    telDeviceCommands = component "IoTDeviceCommandService" "Registers and calibrates the virtual node of a plot." "Command service"
                    telIncidentCommands = component "AgroclimaticIncidentCommandService" "Raises, snoozes and normalises alerts; publishes incident events." "Command service"
                    telSimulator = component "VirtualNodeTelemetrySimulator" "Generates labelled synthetic weather and soil readings for each virtual node." "Scheduled service"
                    telFrostMonitor = component "FrostForecastMonitor" "Evaluates the forecast and raises frost alerts; run by FrostForecastMonitorScheduler." "Spring @Scheduled"
                    telRetention = component "TelemetryRetentionScheduler" "Deletes readings past their retention period." "Spring @Scheduled"
                    telHandlers = component "Telemetry Event Handlers" "WeatherForecastIngestedEventHandler and WinterWarmthEvaluatedEventHandler raise the alerts those events call for." "Event handlers"
                    telThresholds = component "AgroclimaticThresholdEvaluator" "Evaluates frost, heat and water stress thresholds." "Domain service"
                    telQueries = component "Telemetry Query Services" "Readings, devices, incidents and forecasts; IncidentAccessPolicy checks the owner." "Query services"
                    telMeteo = component "Open-Meteo Adapters" "OpenMeteoHourlyWeatherAdapter and OpenMeteoWeatherClientAdapter." "HTTP client adapters"
                    telAcl = component "Telemetry Outbound ACL" "ExternalOrchardService and ExternalPhenologyService." "ACL clients"
                    telFacade = component "TelemetryContextFacade" "Read-only facade of alerts, readings and weather." "ACL facade"
                    telRepositories = component "Telemetry JPA Repositories" "Devices, telemetry series, hourly readings and incidents." "Spring Data JPA"
                }

                group "Phenology" {
                    phenHarvestController = component "HarvestRecordController" "Records and corrects the harvest history of a plot." "Spring MVC controller"
                    phenMetricController = component "PhenologyMetricController" "Winter chill, alternate-bearing index and the phenological calendar." "Spring MVC controller"
                    phenCommands = component "HarvestRecordCommandService" "Stores the historical harvests within the campaign policy." "Command service"
                    phenQueries = component "Phenology Query Services" "HarvestRecordQueryService and PhenologyMetricQueryService." "Query services"
                    phenCalculators = component "Bearing and Chill Calculators" "HoblynBbiCalculatorService, ErezDynamicModelCalculator, ChillSeasonEvaluator and HarvestCampaignYearPolicy." "Domain services"
                    phenWarmthMonitor = component "WinterWarmthMonitor" "Evaluates winter chill and publishes WinterWarmthEvaluated; run by WinterWarmthMonitorScheduler." "Spring @Scheduled"
                    phenMeteo = component "OpenMeteoArchiveTemperatureAdapter" "Reads the archived hourly temperatures." "HTTP client adapter"
                    phenAcl = component "Phenology Outbound ACL" "ExternalOrchardService: reads plot location and variety." "ACL client"
                    phenFacade = component "PhenologyContextFacade" "Read-only facade of chill, bearing index and floral potential." "ACL facade"
                    phenRepositories = component "Phenology JPA Repositories" "Chill trackers and historical harvest entries." "Spring Data JPA"
                }

                group "Thinning" {
                    thinSamplingControllers = component "Sampling Controllers" "FieldSamplingController and PlotSamplingCollectionController: sampling rounds, with the optional fruit sample, and their summaries." "Spring MVC controllers"
                    thinPrescriptionControllers = component "Prescription Controllers" "ThinningPrescriptionController, ThinningPrescriptionsController, ThinningEventController and ThinningExecutionController." "Spring MVC controllers"
                    thinPrescriptionCommands = component "FruitThinningPrescriptionCommandService" "Records sampling rounds and issues the thinning prescription." "Command service"
                    thinExecutionCommands = component "ConfirmThinningExecutionCommandService" "Confirms the execution against the biological window; publishes ThinningExecutionConfirmed." "Command service"
                    thinHandlers = component "Thinning Event Handlers" "SamplingRoundCompletedEventHandler and CampaignHarvestSettledEventHandler." "Event handlers"
                    thinLoad = component "CropLoadBalancingCalculatorService" "Sustainable crop load and removal target." "Domain service"
                    thinSampling = component "Sampling Domain Services" "FieldSamplingDeduplicator, SamplingCoverageEvaluator and StudentTQuantiles." "Domain services"
                    thinCaliber = component "Caliber and Yield Services" "CaliberModelFittingService, CaliberProjectionService and YieldEstimationService." "Domain services"
                    thinQueries = component "Thinning Query Services" "Sampling states and summaries, events, prescriptions and outlook; PrescriptionAccessPolicy checks the owner." "Query services"
                    thinAcl = component "Thinning Outbound ACL" "ExternalOrchardService and ExternalPhenologyService." "ACL clients"
                    thinFacade = component "ThinningContextFacade" "Read-only facade of crop load, samplings, caliber and execution." "ACL facade"
                    thinRepositories = component "Thinning JPA Repositories" "Sampling rounds, prescriptions and caliber calibration observations." "Spring Data JPA"
                }

                group "Settlement" {
                    setHarvestController = component "HarvestSettlementController" "Settles a campaign with green, black and discarded olives." "Spring MVC controller"
                    setDossierControllers = component "Dossier Controllers" "AgronomicDossierController, AgronomicReportCertificationController and DossierVerificationController." "Spring MVC controllers"
                    setHarvestCommands = component "HarvestSettlementCommandService" "Validates and stores the settlement; publishes CampaignHarvestSettled." "Command service"
                    setDossierCommands = component "Dossier Command Services" "SealAgronomicDossierCommandService and CertifyAgronomicDossierCommandService." "Command services"
                    setHandler = component "ThinningExecutionConfirmedEventHandler" "Records the confirmed thinning execution for the dossier." "Event handler"
                    setQueries = component "Settlement Query Services" "Settlements, provisional and sealed dossiers, and CommercialSizeGradeQueryService." "Query services"
                    setDomain = component "Settlement Domain Services" "StabilizationCurveCalculatorService and CryptographicHashService." "Domain services"
                    setPdf = component "OpenPDF Dossier Adapters" "Agronomic, provisional and sealed dossier PDFs." "OpenPDF"
                    setAcl = component "Settlement Outbound ACL" "ExternalOrchardService, ExternalPhenologyService, ExternalProfileService, ExternalTelemetryService and ExternalThinningService." "ACL clients"
                    setFacade = component "SettlementContextFacade" "Read-only facade of settlements and provisional dossiers." "ACL facade"
                    setRepositories = component "Settlement JPA Repositories" "Settled harvests, reports, dossiers, receipts and thinning execution records." "Spring Data JPA"
                }

                group "Territory" {
                    terSectorControllers = component "Sector Controllers" "SectorZoneController and PlotSectorAssignmentController: sectors and the plots assigned to them." "Spring MVC controllers"
                    terMemberControllers = component "Member and Risk Controllers" "CooperativeMemberController, MemberPlotController and SectorAlertController." "Spring MVC controllers"
                    terIntakeControllers = component "Intake Controllers" "IntakeForecastController and CaliberRangeController." "Spring MVC controllers"
                    terSectorCommands = component "Sector Command Services" "SectorZoneCommandService and PlotSectorAssignmentCommandService." "Command services"
                    terAlertCommands = component "SectorAlertCommandService" "Raises and clears sector alerts with SectorAlertEvaluator." "Command service"
                    terCaliberCommands = component "CaliberRangeSetCommandService" "Replaces the license's caliber ranges." "Command service"
                    terQueries = component "Territory Query Services" "Members, member plots with their member code, sectors, alerts, caliber ranges and the intake forecast." "Query services"
                    terDomain = component "Territory Domain Services" "TerritorialRiskAggregationService, YieldAggregationDomainService and SectorAlertPolicy." "Domain services"
                    terAccess = component "LicenseAccessPolicy" "Resolves the manager's license and limits reads to its sponsored members with consent." "Access policy"
                    terHandler = component "ReevaluateSectorAlertsOnPlotRiskChangedHandler" "Re-evaluates sector alerts when plots, incidents, samplings or executions change." "Event handler"
                    terScheduler = component "SectorAlertScheduler" "Re-evaluates the sector alerts on schedule." "Spring @Scheduled"
                    terAcl = component "Territory Outbound ACL" "ExternalIamService, ExternalProfileService, ExternalSubscriptionService, ExternalOrchardService, ExternalTelemetryService, ExternalPhenologyService, ExternalThinningService and ExternalSettlementService." "ACL clients"
                    terRepositories = component "Territory JPA Repositories" "Sector zones, plot assignments, sector alerts and caliber range sets." "Spring Data JPA"
                }
            }
        }

        mail = softwareSystem "Brevo" "External transactional email service." {
            tags "External"
        }
        payment = softwareSystem "Mercado Pago" "External payment service for individual producer subscriptions." {
            tags "External"
        }
        weather = softwareSystem "Open-Meteo" "External weather service with hourly history and forecasts." {
            tags "External"
        }

        # Container level
        native -> api "Calls the REST interface" "HTTPS / JSON; JWT"
        cross -> api "Calls the REST interface" "HTTPS / JSON; JWT"
        api -> db "Reads and writes domain data" "SQL / JDBC; TLS"
        api -> mail "Sends verification and recovery emails" "HTTPS / JSON"
        api -> payment "Creates checkout; verifies payments" "HTTPS / JSON"
        payment -> api "Notifies payment changes" "HTTPS / signed webhook"
        api -> weather "Retrieves hourly history and forecasts" "HTTPS / JSON"

        # IAM
        native -> iamAuthController "Signs up, verifies, signs in and resets the password" "HTTPS / JSON"
        cross -> iamAuthController "Signs up, verifies, signs in and resets the password" "HTTPS / JSON"
        native -> iamResetLinkPage "Opens the password reset link" "HTTPS"
        iamSecurityFilter -> iamTokens "Validates the access token"
        iamRateLimit -> iamAuthController "Filters authentication requests"
        iamAuthController -> iamAccountCommands "Delegates account commands"
        iamAuthController -> iamSessionCommands "Delegates session commands"
        iamAuthController -> iamQueries "Reads accounts"
        iamResetLinkPage -> iamQueries "Checks the reset token"
        iamAccountCommands -> iamHashing "Hashes passwords and codes"
        iamAccountCommands -> iamCodes "Generates verification codes"
        iamAccountCommands -> iamEmail "Sends verification and reset emails"
        iamAccountCommands -> iamRepositories "Loads and saves accounts"
        iamSessionCommands -> iamTokens "Issues and rotates tokens"
        iamSessionCommands -> iamRepositories "Loads and saves sessions"
        iamAccountCommands -> iamSessionsHandler "Publishes PasswordChanged" "Spring event"
        iamSessionsHandler -> iamSessionCommands "Revokes sessions"
        iamQueries -> iamRepositories "Reads accounts"
        iamCleanup -> iamRepositories "Removes unverified accounts and expired sessions"
        iamFacade -> iamQueries "Reads accounts and roles"
        iamEmail -> mail "Sends emails" "HTTPS / JSON"
        iamRepositories -> db "Reads and writes iam tables" "JDBC"

        # Profiles
        native -> profController "Reads and edits the profile" "HTTPS / JSON"
        cross -> profController "Reads and edits the profile" "HTTPS / JSON"
        profController -> profCommands "Delegates profile commands"
        profController -> profQueries "Reads profiles"
        profCommands -> profPhone "Validates phone numbers"
        profCommands -> profRepositories "Loads and saves profiles"
        profQueries -> profRepositories "Reads profiles"
        iamAccountCommands -> profHandlers "Publishes UserSignedUp and account deletion events" "Spring event"
        profHandlers -> profCommands "Creates and deletes profiles"
        profCommands -> profAcl "Reads the account"
        profAcl -> iamFacade "Reads accounts" "ACL"
        profFacade -> profQueries "Reads profiles"
        profRepositories -> db "Reads and writes profiles tables" "JDBC"

        # Subscription
        native -> subProducerControllers "Reads plans, starts checkout, redeems extensions" "HTTPS / JSON"
        native -> subRedemptionControllers "Previews and redeems a sponsorship code with consent" "HTTPS / JSON"
        cross -> subManagerControllers "Activates the license; issues and revokes codes" "HTTPS / JSON"
        payment -> subWebhook "Notifies payment changes" "HTTPS / signed webhook"
        subProducerControllers -> subSubscriptionCommands "Delegates subscription commands"
        subProducerControllers -> subQuotaCommands "Delegates quota extensions"
        subRedemptionControllers -> subRedemptionCommands "Delegates redemption and consent"
        subRateLimit -> subRedemptionControllers "Filters redemption requests"
        subManagerControllers -> subLicenseCommands "Delegates license commands"
        subManagerControllers -> subCodeCommands "Delegates code commands"
        subWebhook -> subSubscriptionCommands "Confirms payments"
        subProducerControllers -> subQueries "Reads subscriptions and quotas"
        subManagerControllers -> subQueries "Reads licenses and codes"
        subSubscriptionCommands -> subPolicies "Prices and extends plans"
        subSubscriptionCommands -> subPayments "Creates checkout; verifies payments"
        subPayments -> payment "Calls the payment API" "HTTPS / JSON"
        subCodeCommands -> subCipher "Generates and encrypts codes"
        subRedemptionCommands -> subCipher "Decrypts codes"
        subSubscriptionCommands -> subRepositories "Loads and saves subscriptions"
        subLicenseCommands -> subRepositories "Loads and saves licenses"
        subCodeCommands -> subRepositories "Loads and saves codes"
        subRedemptionCommands -> subRepositories "Saves redemptions and consents"
        subQuotaCommands -> subRepositories "Saves extensions"
        subQueries -> subRepositories "Reads records"
        iamAccountCommands -> subHandlers "Publishes account deletion events" "Spring event"
        subHandlers -> subLicenseCommands "Releases seats and licenses"
        subRedemptionCommands -> subAcl "Reads account, profile and plots"
        subAcl -> iamFacade "Reads accounts" "ACL"
        subAcl -> profFacade "Reads contact" "ACL"
        subAcl -> orcFacade "Reads sponsored hectares" "ACL"
        subFacade -> subQueries "Reads entitlements and sponsorships"
        subRepositories -> db "Reads and writes subscription tables" "JDBC"

        # Orchard
        native -> orcPlotController "Registers and edits plots" "HTTPS / JSON"
        native -> orcFieldNoteController "Records field notes" "HTTPS / JSON"
        orcPlotController -> orcPlotCommands "Delegates plot commands"
        orcPlotController -> orcQueries "Reads plots"
        orcFieldNoteController -> orcFieldNoteCommands "Delegates note commands"
        orcFieldNoteController -> orcQueries "Reads notes"
        orcPlotCommands -> orcGeometry "Validates geometry and area"
        orcPlotCommands -> orcAccess "Checks ownership"
        orcFieldNoteCommands -> orcAccess "Checks ownership"
        orcPlotCommands -> orcAcl "Checks the hectare quota"
        orcAcl -> subFacade "Reads entitlements" "ACL"
        orcPlotCommands -> orcRepositories "Loads and saves plots"
        orcFieldNoteCommands -> orcRepositories "Saves notes and photos"
        orcQueries -> orcRepositories "Reads plots and notes"
        orcFacade -> orcQueries "Reads plots"
        orcRepositories -> db "Reads and writes orchard tables" "JDBC"

        # Telemetry
        native -> telControllers "Reads readings and manages the virtual node" "HTTPS / JSON"
        native -> telIncidentController "Reads, snoozes and dismisses alerts" "HTTPS / JSON"
        native -> telForecastController "Reads the forecast" "HTTPS / JSON"
        telControllers -> telDeviceCommands "Delegates device commands"
        telControllers -> telQueries "Reads readings and trends"
        telIncidentController -> telIncidentCommands "Delegates alert commands"
        telIncidentController -> telQueries "Reads alerts"
        telForecastController -> telQueries "Reads the forecast"
        telSimulator -> telRepositories "Saves synthetic readings"
        telSimulator -> telThresholds "Evaluates readings"
        telThresholds -> telIncidentCommands "Raises threshold alerts"
        telFrostMonitor -> telMeteo "Fetches the forecast"
        telFrostMonitor -> telIncidentCommands "Raises frost alerts"
        telHandlers -> telIncidentCommands "Raises alerts"
        telRetention -> telRepositories "Deletes old readings"
        telQueries -> telMeteo "Fetches history and forecast"
        telQueries -> telRepositories "Reads records"
        telIncidentCommands -> telRepositories "Loads and saves incidents"
        telDeviceCommands -> telRepositories "Loads and saves devices"
        telDeviceCommands -> telAcl "Checks the plot"
        telAcl -> orcFacade "Reads plots" "ACL"
        telAcl -> phenFacade "Reads chill" "ACL"
        telMeteo -> weather "Requests hourly weather and forecasts" "HTTPS / JSON"
        telFacade -> telQueries "Reads alerts and weather"
        telRepositories -> db "Reads and writes telemetry tables" "JDBC"

        # Phenology
        native -> phenHarvestController "Records the harvest history" "HTTPS / JSON"
        native -> phenMetricController "Reads chill, bearing index and calendar" "HTTPS / JSON"
        phenHarvestController -> phenCommands "Delegates harvest records"
        phenHarvestController -> phenQueries "Reads harvests"
        phenMetricController -> phenQueries "Reads metrics"
        phenCommands -> phenCalculators "Applies the campaign policy"
        phenQueries -> phenCalculators "Computes the bearing index and chill"
        phenQueries -> phenMeteo "Reads archived temperatures"
        phenWarmthMonitor -> phenCalculators "Evaluates the chill season"
        phenWarmthMonitor -> telHandlers "Publishes WinterWarmthEvaluated" "Spring event"
        phenCommands -> phenAcl "Checks the plot"
        phenQueries -> phenAcl "Reads location and variety"
        phenAcl -> orcFacade "Reads plots" "ACL"
        phenCommands -> phenRepositories "Saves harvest entries"
        phenQueries -> phenRepositories "Reads trackers and entries"
        phenWarmthMonitor -> phenRepositories "Updates chill trackers"
        phenMeteo -> weather "Requests archived temperatures" "HTTPS / JSON"
        phenFacade -> phenQueries "Reads chill and bearing index"
        phenRepositories -> db "Reads and writes phenology tables" "JDBC"

        # Thinning
        native -> thinSamplingControllers "Submits sampling rounds" "HTTPS / JSON"
        native -> thinPrescriptionControllers "Reads advice; confirms execution" "HTTPS / JSON"
        thinSamplingControllers -> thinPrescriptionCommands "Delegates sampling rounds"
        thinSamplingControllers -> thinQueries "Reads sampling states"
        thinPrescriptionControllers -> thinQueries "Reads prescriptions and events"
        thinPrescriptionControllers -> thinExecutionCommands "Delegates the execution"
        thinPrescriptionCommands -> thinSampling "Deduplicates and evaluates coverage"
        thinPrescriptionCommands -> thinLoad "Computes sustainable load"
        thinPrescriptionCommands -> thinCaliber "Estimates yield and caliber"
        thinPrescriptionCommands -> thinHandlers "Publishes SamplingRoundCompleted" "Spring event"
        thinHandlers -> thinPrescriptionCommands "Issues or refreshes the prescription"
        thinQueries -> thinCaliber "Projects caliber"
        thinPrescriptionCommands -> thinAcl "Reads plot and floral potential"
        thinExecutionCommands -> thinAcl "Reads the biological window"
        thinAcl -> orcFacade "Reads plots" "ACL"
        thinAcl -> phenFacade "Reads floral potential and window" "ACL"
        thinPrescriptionCommands -> thinRepositories "Saves rounds and prescriptions"
        thinExecutionCommands -> thinRepositories "Saves the execution"
        thinQueries -> thinRepositories "Reads records"
        thinFacade -> thinQueries "Reads crop load and samplings"
        thinRepositories -> db "Reads and writes thinning tables" "JDBC"

        # Settlement
        native -> setHarvestController "Settles the campaign" "HTTPS / JSON"
        native -> setDossierControllers "Downloads and certifies dossiers" "HTTPS / JSON"
        setHarvestController -> setHarvestCommands "Delegates the settlement"
        setHarvestController -> setQueries "Reads settlements"
        setDossierControllers -> setDossierCommands "Delegates seal and certification"
        setDossierControllers -> setQueries "Reads and verifies dossiers"
        setHarvestCommands -> setDomain "Computes the stabilisation curve"
        setDossierCommands -> setDomain "Hashes the dossier"
        setDossierCommands -> setPdf "Renders the PDF"
        setQueries -> setPdf "Renders the provisional dossier"
        setHarvestCommands -> thinHandlers "Publishes CampaignHarvestSettled" "Spring event"
        thinExecutionCommands -> setHandler "Publishes ThinningExecutionConfirmed" "Spring event"
        setHarvestCommands -> setAcl "Reads plot, profile and history"
        setDossierCommands -> setAcl "Reads the agronomic record"
        setAcl -> orcFacade "Reads plots" "ACL"
        setAcl -> phenFacade "Reads the bearing index" "ACL"
        setAcl -> profFacade "Reads the producer" "ACL"
        setAcl -> telFacade "Reads weather and alerts" "ACL"
        setAcl -> thinFacade "Reads prescriptions and execution" "ACL"
        setHarvestCommands -> setRepositories "Saves settlements"
        setDossierCommands -> setRepositories "Saves dossiers and receipts"
        setHandler -> setRepositories "Saves execution records"
        setQueries -> setRepositories "Reads records"
        setFacade -> setQueries "Reads settlements and provisional dossiers"
        setRepositories -> db "Reads and writes settlement tables" "JDBC"

        # Territory
        cross -> terSectorControllers "Creates sectors and assigns plots" "HTTPS / JSON"
        cross -> terMemberControllers "Reads members, member plots and alerts" "HTTPS / JSON"
        cross -> terIntakeControllers "Reads the intake forecast; replaces caliber ranges" "HTTPS / JSON"
        terSectorControllers -> terSectorCommands "Delegates sector commands"
        terSectorControllers -> terQueries "Reads sectors"
        terMemberControllers -> terQueries "Reads members, plots and alerts"
        terIntakeControllers -> terQueries "Reads the intake forecast"
        terIntakeControllers -> terCaliberCommands "Replaces caliber ranges"
        terSectorCommands -> terAccess "Checks the license"
        terCaliberCommands -> terAccess "Checks the license"
        terQueries -> terAccess "Limits reads to sponsored members"
        terQueries -> terDomain "Aggregates risk and yield"
        terAlertCommands -> terDomain "Applies the alert policy"
        orcPlotCommands -> terHandler "Publishes plot events" "Spring event"
        telIncidentCommands -> terHandler "Publishes incident events" "Spring event"
        thinPrescriptionCommands -> terHandler "Publishes sampling and crop load events" "Spring event"
        thinExecutionCommands -> terHandler "Publishes ThinningExecutionConfirmed" "Spring event"
        terHandler -> terAlertCommands "Re-evaluates sector alerts"
        terScheduler -> terAlertCommands "Re-evaluates sector alerts"
        terAccess -> terAcl "Reads license, sponsorship and consent"
        terQueries -> terAcl "Reads plot, crop load, alerts and dossiers"
        terAlertCommands -> terAcl "Reads plot risk"
        terAcl -> iamFacade "Reads accounts" "ACL"
        terAcl -> profFacade "Reads member names" "ACL"
        terAcl -> subFacade "Reads licenses, sponsorships and consent" "ACL"
        terAcl -> orcFacade "Reads member plots and geometry" "ACL"
        terAcl -> telFacade "Reads agroclimatic alerts" "ACL"
        terAcl -> phenFacade "Reads the bearing index" "ACL"
        terAcl -> thinFacade "Reads crop load, samplings and caliber" "ACL"
        terAcl -> setFacade "Reads settlements and provisional dossiers" "ACL"
        terSectorCommands -> terRepositories "Saves sectors and assignments"
        terAlertCommands -> terRepositories "Saves sector alerts"
        terCaliberCommands -> terRepositories "Saves caliber ranges"
        terQueries -> terRepositories "Reads records"
        terRepositories -> db "Reads and writes territory tables" "JDBC"

    }
    views {
        component api "IamComponents" {
            title "Viora - Identity and Access Management (IAM) Components"
            include native cross db mail iamAuthController iamResetLinkPage iamSecurityFilter iamRateLimit iamAccountCommands iamSessionCommands iamQueries iamSessionsHandler iamTokens iamHashing iamCodes iamEmail iamCleanup iamFacade iamRepositories
            autoLayout tb 300 200
        }
        component api "ProfilesComponents" {
            title "Viora - User Profiles Components"
            include native cross db iamAccountCommands iamFacade profController profCommands profQueries profHandlers profPhone profAcl profFacade profRepositories
            autoLayout tb 300 200
        }
        component api "SubscriptionComponents" {
            title "Viora - Subscription and Cooperative Membership Components"
            include native cross db payment iamAccountCommands iamFacade profFacade orcFacade subProducerControllers subRedemptionControllers subManagerControllers subWebhook subSubscriptionCommands subLicenseCommands subCodeCommands subRedemptionCommands subQuotaCommands subQueries subPolicies subPayments subCipher subRateLimit subHandlers subAcl subFacade subRepositories
            autoLayout tb 300 200
        }
        component api "OrchardComponents" {
            title "Viora - Olive Orchard and Plot Management Components"
            include native db subFacade orcPlotController orcFieldNoteController orcPlotCommands orcFieldNoteCommands orcQueries orcGeometry orcAccess orcAcl orcFacade orcRepositories
            autoLayout tb 300 200
        }
        component api "TelemetryComponents" {
            title "Viora - Agroclimatic Telemetry and Sensor Monitoring Components"
            include native db weather orcFacade phenFacade phenWarmthMonitor telControllers telIncidentController telForecastController telDeviceCommands telIncidentCommands telSimulator telFrostMonitor telRetention telHandlers telThresholds telQueries telMeteo telAcl telFacade telRepositories
            autoLayout tb 300 200
        }
        component api "PhenologyComponents" {
            title "Viora - Phenology and Historical Bearing Analytics Components"
            include native db weather orcFacade telHandlers phenHarvestController phenMetricController phenCommands phenQueries phenCalculators phenWarmthMonitor phenMeteo phenAcl phenFacade phenRepositories
            autoLayout tb 300 200
        }
        component api "ThinningComponents" {
            title "Viora - Crop Load Regulation and Thinning Advisory Components"
            include native db orcFacade phenFacade setHarvestCommands setHandler terHandler thinSamplingControllers thinPrescriptionControllers thinPrescriptionCommands thinExecutionCommands thinHandlers thinLoad thinSampling thinCaliber thinQueries thinAcl thinFacade thinRepositories
            autoLayout tb 300 200
        }
        component api "SettlementComponents" {
            title "Viora - Harvest Settlement and Performance Reporting Components"
            include native db orcFacade phenFacade profFacade telFacade thinFacade thinHandlers thinExecutionCommands setHarvestController setDossierControllers setHarvestCommands setDossierCommands setHandler setQueries setDomain setPdf setAcl setFacade setRepositories
            autoLayout tb 300 200
        }
        component api "TerritoryComponents" {
            title "Viora - Cooperative Operations and Territorial Intelligence Components"
            include cross db iamFacade profFacade subFacade orcFacade telFacade phenFacade thinFacade setFacade orcPlotCommands telIncidentCommands thinPrescriptionCommands thinExecutionCommands terSectorControllers terMemberControllers terIntakeControllers terSectorCommands terAlertCommands terCaliberCommands terQueries terDomain terAccess terHandler terScheduler terAcl terRepositories
            autoLayout tb 300 200
        }
        styles {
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
            element "Viora" {
                color #1463A5
                stroke #1463A5
                strokeWidth 5
            }
            element "Container" {
                color #1463A5
                stroke #1463A5
            }
            element "MobileApp" {
                shape MobileDevicePortrait
                width 430
                height 490
            }
            element "Backend" {
                shape Shell
                strokeWidth 5
            }
            element "Database" {
                shape Cylinder
                height 340
                background #EFF6FC
            }
            element "Component" {
                shape Component
                background #EFF6FC
                color #1463A5
                stroke #1463A5
            }
            element "External" {
                color #9E3535
                stroke #B94A48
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
