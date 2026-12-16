---
layout: page
title: Deploy365 API reference
permalink: /developers/api/
description: Reviewed Deploy365 HTTP API reference.
---

# Deploy365 HTTP API Reference

This is a consolidated reference for documented Deploy365 HTTP endpoints. API contracts can change; confirm request and response details against the approved source revision before use.

## Table of contents

- [Scope and conventions](#scope-and-conventions)
- [Security considerations](#security-considerations)
- [Request and workflow APIs](#request-and-workflow-apis)
- [Settings and metadata APIs](#settings-and-metadata-apis)
- [Enrollment group and directory APIs](#enrollment-group-and-directory-apis)
- [Launch execution and status APIs](#launch-execution-and-status-apis)
- [Approval APIs](#approval-apis)
- [Notification APIs](#notification-apis)
- [Legacy and test routes](#legacy-and-test-routes)
- [Maintenance](#maintenance)

<details markdown="1">
<summary>API endpoint index (84 endpoints)</summary>

- [`GET /api/AppVersion`](#endpoint-get-api-appversion)
- [`GET /api/Get365EnrollGroups`](#endpoint-get-api-get365enrollgroups)
- [`GET, OPTIONS /api/GetRequestCards`](#endpoint-get-options-api-getrequestcards)
- [`POST, OPTIONS /api/CreateRequest`](#endpoint-post-options-api-createrequest)
- [`POST, OPTIONS /api/CreateLaunch`](#endpoint-post-options-api-createlaunch)
- [`POST /api/StartWorkflow`](#endpoint-post-api-startworkflow)
- [`GET, OPTIONS /api/GetInProgressRequestsWithLaunches`](#endpoint-get-options-api-getinprogressrequestswithlaunches)
- [`GET, OPTIONS /api/GetLaunchProgressForRequest`](#endpoint-get-options-api-getlaunchprogressforrequest)
- [`GET, OPTIONS /api/GetLaunchDetailsWithTasklogs`](#endpoint-get-options-api-getlaunchdetailswithtasklogs)
- [`GET, OPTIONS /api/GetTemplateSteps`](#endpoint-get-options-api-gettemplatesteps)
- [`GET, OPTIONS /api/GetEntitiesByStatusCategory`](#endpoint-get-options-api-getentitiesbystatuscategory)
- [`POST, OPTIONS /api/AddEntity`](#endpoint-post-options-api-addentity)
- [`GET, OPTIONS /api/GetEntities`](#endpoint-get-options-api-getentities)
- [`GET, OPTIONS /api/GetEntity`](#endpoint-get-options-api-getentity)
- [`PUT, OPTIONS /api/UpdateEntity`](#endpoint-put-options-api-updateentity)
- [`DELETE, OPTIONS /api/DeleteEntity`](#endpoint-delete-options-api-deleteentity)
- [`DELETE, OPTIONS /api/DeleteGroupSettings`](#endpoint-delete-options-api-deletegroupsettings)
- [`DELETE, OPTIONS /api/PurgeEntities`](#endpoint-delete-options-api-purgeentities)
- [`PATCH, OPTIONS /api/RestoreEntity`](#endpoint-patch-options-api-restoreentity)
- [`GET, OPTIONS /api/GetSettingsByGroup`](#endpoint-get-options-api-getsettingsbygroup)
- [`POST, OPTIONS /api/InitAzure`](#endpoint-post-options-api-initazure)
- [`GET, OPTIONS /api/GetEnumsForUI`](#endpoint-get-options-api-getenumsforui)
- [`GET, POST, OPTIONS /api/Login`](#endpoint-get-post-options-api-login)
- [`GET /api/GetSetting`](#endpoint-get-api-getsetting)
- [`GET /api/GetSettings`](#endpoint-get-api-getsettings)
- [`GET, OPTIONS /api/GetSettingTypes`](#endpoint-get-options-api-getsettingtypes)
- [`GET, OPTIONS /api/GetLaunchTypes`](#endpoint-get-options-api-getlaunchtypes)
- [`GET, OPTIONS /api/GetRequestTypes`](#endpoint-get-options-api-getrequesttypes)
- [`GET, OPTIONS /api/GetJobResultTypeMetadata`](#endpoint-get-options-api-getjobresulttypemetadata)
- [`GET, OPTIONS /api/GetHelp`](#endpoint-get-options-api-gethelp)
- [`GET, OPTIONS /api/GetSettingTypeMetadata`](#endpoint-get-options-api-getsettingtypemetadata)
- [`GET, OPTIONS /api/GetSettingValue`](#endpoint-get-options-api-getsettingvalue)
- [`GET, OPTIONS /api/GetJobProfiles`](#endpoint-get-options-api-getjobprofiles)
- [`GET, OPTIONS /api/GetRequestCardJobProfiles`](#endpoint-get-options-api-getrequestcardjobprofiles)
- [`POST, OPTIONS /api/UpdateRequestCardJobProfiles`](#endpoint-post-options-api-updaterequestcardjobprofiles)
- [`GET, OPTIONS /api/GetLaunchTemplate`](#endpoint-get-options-api-getlaunchtemplate)
- [`POST, OPTIONS /api/ValidateLaunchTemplate`](#endpoint-post-options-api-validatelaunchtemplate)
- [`POST, OPTIONS /api/GetTemplateSettingsOverview`](#endpoint-post-options-api-gettemplatesettingsoverview)
- [`POST, OPTIONS /api/AssignTemplateSetting`](#endpoint-post-options-api-assigntemplatesetting)
- [`GET, OPTIONS /api/GetAvailableLicenses`](#endpoint-get-options-api-getavailablelicenses)
- [`GET, OPTIONS /api/GetARMRegions`](#endpoint-get-options-api-getarmregions)
- [`POST, OPTIONS /api/RefreshJobProfileVMSizes`](#endpoint-post-options-api-refreshjobprofilevmsizes)
- [`GET, OPTIONS /api/GetEnrollGroupsOverview`](#endpoint-get-options-api-getenrollgroupsoverview)
- [`GET, OPTIONS /api/GetAssignedGroups`](#endpoint-get-options-api-getassignedgroups)
- [`GET, OPTIONS /api/SearchEntraGroups`](#endpoint-get-options-api-searchentragroups)
- [`POST, OPTIONS /api/ValidateEnrollGroup`](#endpoint-post-options-api-validateenrollgroup)
- [`POST, OPTIONS /api/CreateEnrollGroup`](#endpoint-post-options-api-createenrollgroup)
- [`POST, OPTIONS /api/AddGroupOwnersWithRegistration`](#endpoint-post-options-api-addgroupownerswithregistration)
- [`POST, OPTIONS /api/RemoveGroupOwnerWithRegistration`](#endpoint-post-options-api-removegroupownerwithregistration)
- [`GET, OPTIONS /api/GetGroupOwnersWithRegistration`](#endpoint-get-options-api-getgroupownerswithregistration)
- [`GET, OPTIONS /api/GetUsers`](#endpoint-get-options-api-getusers)
- [`GET, OPTIONS /api/GetUserInfo`](#endpoint-get-options-api-getuserinfo)
- [`GET, OPTIONS /api/GetCloudW365Licenses`](#endpoint-get-options-api-getcloudw365licenses)
- [`GET /api/HasCloudPC`, `GET /api/GetCloudPCById`, `GET /api/HasSpecificCloudPC`](#endpoint-get-api-hascloudpc-get-api-getcloudpcbyid-get-api-hasspecificcloudpc)
- [`GET, OPTIONS /api/GetApprovers`](#endpoint-get-options-api-getapprovers)
- [`GET, OPTIONS /api/GetMessage`](#endpoint-get-options-api-getmessage)
- [`GET, OPTIONS /api/GetLaunchHierarchy`](#endpoint-get-options-api-getlaunchhierarchy)
- [`GET, OPTIONS /api/PreviewLaunchCreation`](#endpoint-get-options-api-previewlaunchcreation)
- [`GET, OPTIONS /api/GetRequestExecutionOverview`](#endpoint-get-options-api-getrequestexecutionoverview)
- [`POST, OPTIONS /api/RunLaunch`](#endpoint-post-options-api-runlaunch)
- [`POST, OPTIONS /api/ReleaseManualExecutionClaim`](#endpoint-post-options-api-releasemanualexecutionclaim)
- [`POST, OPTIONS /api/CancelQueuedManualExecution`](#endpoint-post-options-api-cancelqueuedmanualexecution)
- [`DELETE, OPTIONS /api/DeleteManualExecutionResults`](#endpoint-delete-options-api-deletemanualexecutionresults)
- [`GET, OPTIONS /api/GetSchedulerData`](#endpoint-get-options-api-getschedulerdata)
- [`GET, OPTIONS /api/GetRequestCountsByCategory`](#endpoint-get-options-api-getrequestcountsbycategory)
- [`PUT, OPTIONS /api/UpdateStatus`](#endpoint-put-options-api-updatestatus)
- [`POST, OPTIONS /api/SetLaunchSetting`](#endpoint-post-options-api-setlaunchsetting)
- [`GET, OPTIONS /api/GetLaunchSetting`](#endpoint-get-options-api-getlaunchsetting)
- [`GET, OPTIONS /api/GetLaunchSettings`](#endpoint-get-options-api-getlaunchsettings)
- [`DELETE, POST, OPTIONS /api/DeleteRequestWithLaunches`](#endpoint-delete-post-options-api-deleterequestwithlaunches)
- [`DELETE, POST, OPTIONS /api/DeleteLaunchesFromRequest`](#endpoint-delete-post-options-api-deletelaunchesfromrequest)
- [`GET, OPTIONS /api/GetApprovalReview`](#endpoint-get-options-api-getapprovalreview)
- [`POST, OPTIONS /api/SubmitManualApprovalResult`](#endpoint-post-options-api-submitmanualapprovalresult)
- [`GET, POST /api/ApprovalCallback`](#endpoint-get-post-api-approvalcallback)
- [`POST, OPTIONS /api/SubmitApprovalResult`](#endpoint-post-options-api-submitapprovalresult)
- [`GET, OPTIONS /api/GetNotifications`](#endpoint-get-options-api-getnotifications)
- [`GET, OPTIONS /api/GetUnreadNotificationCount`](#endpoint-get-options-api-getunreadnotificationcount)
- [`POST, OPTIONS /api/MarkNotificationAsRead`](#endpoint-post-options-api-marknotificationasread)
- [`POST, OPTIONS /api/MarkAllNotificationsAsRead`](#endpoint-post-options-api-markallnotificationsasread)
- [`POST, OPTIONS /api/SendNotification`](#endpoint-post-options-api-sendnotification)
- [`POST, OPTIONS /api/SendNotificationToAdmin`](#endpoint-post-options-api-sendnotificationtoadmin)
- [`GET, OPTIONS /api/GetJobProfileCheckStatus`](#endpoint-get-options-api-getjobprofilecheckstatus)
- [`POST, OPTIONS /api/RecheckJobProfile`](#endpoint-post-options-api-recheckjobprofile)
- [`POST, OPTIONS /api/CompleteJobProfileCheck`](#endpoint-post-options-api-completejobprofilecheck)

</details>

## Scope and conventions

[Return to table of contents](#table-of-contents)

- Scope is the endpoint set present in the existing solution API documentation and shortlist, less test-data, diagnostic, seed, and other test-only endpoints. The active Function attributes are the route/method source of truth.
- Default route: `/api/{FunctionName}`; confirm actual routes in the target service.
- `OPTIONS` is a CORS preflight method where listed. It is not a business operation. Exact preflight response behavior varies by handler.
- The route and method descriptions are a documentation snapshot; confirm they match the deployed service before use.
- **Not verified** means the available documentation does not establish a complete contract. Do not infer fields or status codes from an older document.
- Examples use reserved `.invalid` domains and placeholder IDs. They are illustrative only and contain no tenant-specific values or credentials.
- Examples are provided only where the request/response shape was verified; an omitted example indicates the wire contract still needs review rather than approval to invent one.

[Return to table of contents](#table-of-contents)

## Security considerations

[Return to table of contents](#table-of-contents)

> This API reference is not a security assessment and does not guarantee identity validation, access controls, or tenant configuration. Have the responsible security and service owners verify these separately before use.

## Request and workflow APIs

[Return to table of contents](#table-of-contents)

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`GET /api/AppVersion`](#endpoint-get-api-appversion) | Returns the application version. | No parameters or body. | Not verified; review the target service contract. |
| [`GET /api/Get365EnrollGroups`](#endpoint-get-api-get365enrollgroups) | Lists Enroll365 groups, optionally filtered and enriched with counts. | Query: `userId` (optional), `includeCounts` (optional boolean), `monthsBack` (optional positive integer; defaults to 12). | `200`: JSON response from group lookup (the exact shape depends on `includeCounts`; full schema not verified). `404` when lookup returns null. Other error statuses not fully verified. |
| [`GET, OPTIONS /api/GetRequestCards`](#endpoint-get-options-api-getrequestcards) | Returns request-card settings, optionally scoped by group. | Query: `groupIds` (optional comma-separated GUIDs). | `200`: array of request-card records (exact projected fields not verified). Error response schema/statuses not fully verified. |
| [`POST, OPTIONS /api/CreateRequest`](#endpoint-post-options-api-createrequest) | Creates a request from a selected request card. | JSON body. Verified fields parsed by the handler: required `requestCardId`, `userId`; `groupId`, `username`, `userType`, `enrollOnDate`, `revokeOnDate`, `jobProfile`, `environmentType`, `testMode`, `notifyAdmin`, `forceCreate`, `requestorId`, `requestorDisplayName` are also read. Exact conditional requirements and types beyond those names: verify the handler before relying on them. | `400` for missing body, invalid JSON, required-field or validation failures; error objects include `error` and often `code`/`field`. Success body and final status not verified in this inspection. |
| [`POST, OPTIONS /api/CreateLaunch`](#endpoint-post-options-api-createlaunch) | Creates launch entities for an existing request. | `requestID` in query or JSON body (`requestID`, `requestId`, or `requestid`). | `200`: result object; source documentation says `entities` maps created workflow node IDs to launch record IDs. `400` validation/service errors; `500` unexpected failure. Exact success schema should be rechecked against `Launches.CreateLaunch`. |
| [`POST /api/StartWorkflow`](#endpoint-post-api-startworkflow) | Starts a workflow. | Request body/parameters: Not verified here. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetInProgressRequestsWithLaunches`](#endpoint-get-options-api-getinprogressrequestswithlaunches) | Returns in-progress requests and launch data. | Query: `groupIds` (optional comma-separated GUIDs), `skipAuxiliaryTypes` (optional boolean). | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetLaunchProgressForRequest`](#endpoint-get-options-api-getlaunchprogressforrequest) | Returns launch progress for one request. | Function parameter `requestID` (required); `skipAuxiliaryTypes` query (optional boolean). The default route is `/api/GetLaunchProgressForRequest`, but the attribute has no route template for `requestID`; runtime binding of that parameter requires deployment verification. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetLaunchDetailsWithTasklogs`](#endpoint-get-options-api-getlaunchdetailswithtasklogs) | Returns launch details and task logs. | Function parameter `launchID` plus query `requestID` (required). The default route is `/api/GetLaunchDetailsWithTasklogs`, but the attribute has no route template for `launchID`; runtime binding of that parameter requires deployment verification. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetTemplateSteps`](#endpoint-get-options-api-gettemplatesteps) | Returns ordered approval/notification workflow steps. | Query: `templateId` required. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetEntitiesByStatusCategory`](#endpoint-get-options-api-getentitiesbystatuscategory) | Returns entities grouped/filtered by status category. | Query/body schema: Not verified. | Success schema and status codes: Not verified. |

Sanitized examples for verified request/response shapes:

```http
GET /api/AppVersion
```

```json
{ "version": "1.0.1" }
```

```http
POST /api/CreateRequest
Content-Type: application/json
```

```json
{
  "requestCardId": "00000000-0000-0000-0000-000000000001",
  "groupId": "00000000-0000-0000-0000-000000000002",
  "userId": "00000000-0000-0000-0000-000000000003",
  "username": "sample.user@example.invalid",
  "environmentType": 1
}
```

The CreateRequest example demonstrates parsed field names only; validity depends on the selected card, identity type, environment, and handler validation. Do not use it as a guaranteed-success payload.

[Return to table of contents](#table-of-contents)

## Settings and metadata APIs

[Return to table of contents](#table-of-contents)

### Entity and group settings

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`POST, OPTIONS /api/AddEntity`](#endpoint-post-options-api-addentity) | Creates a typed database entity. | JSON body required. `entitytype` can be supplied in the query or as `entitytype`/`EntityType` in JSON; remaining fields are entity-specific. | `400` for missing/invalid body, missing/unknown entity type, or entity creation failure; success response fields and database error statuses are not fully verified. |
| [`GET, OPTIONS /api/GetEntities`](#endpoint-get-options-api-getentities) | Queries entity records. | Query: `entity` required; `filter`, `columns`, `nextpageid` optional; `pagesize` defaults to 50. For `settings`, projected columns may be augmented with audit fields. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetEntity`](#endpoint-get-options-api-getentity) | Reads one entity record. | Query: `entitytype` required, plus `id` or both legacy `partitionKey` and `rowKey`. | `200`: entity object; `400` invalid/missing identity; `404 { error: "Record not found" }`; `500 { error, details }`. |
| [`PUT, OPTIONS /api/UpdateEntity`](#endpoint-put-options-api-updateentity) | Partially updates an entity. | JSON body required; `entitytype` and `ID` can be read from query/body (entity payload is type-specific). | Not verified; review the target service contract. |
| [`DELETE, OPTIONS /api/DeleteEntity`](#endpoint-delete-options-api-deleteentity) | Soft-deletes one entity. | Query `entitytype` and `id`, or body values `entitytype` and `entityid`. | Not verified; review the target service contract. |
| [`DELETE, OPTIONS /api/DeleteGroupSettings`](#endpoint-delete-options-api-deletegroupsettings) | Soft-deletes settings for a group. | `groupId` query or JSON body; required GUID. | Not verified; review the target service contract. |
| [`DELETE, OPTIONS /api/PurgeEntities`](#endpoint-delete-options-api-purgeentities) | Permanently purges entities or soft-deleted records. | Query/body schema not re-verified. Existing API docs describe `entity`, optional `id` or `toDate`, and optional `forced`; verify against handler before use. | Destructive operation. Response/status schema not fully verified. |
| [`PATCH, OPTIONS /api/RestoreEntity`](#endpoint-patch-options-api-restoreentity) | Restores a soft-deleted entity. | Query/body schema not re-verified. Existing API docs describe entity type and ID. | Success/error schema/status not fully verified. |
| [`GET, OPTIONS /api/GetSettingsByGroup`](#endpoint-get-options-api-getsettingsbygroup) | Retrieves settings for one group. | Query: `groupId` required GUID; `filter`, `columns` optional. | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/InitAzure`](#endpoint-post-options-api-initazure) | Initializes Azure Storage tables. | No body documented; recheck handler before relying on that. | Existing docs describe `200` success and `207` partial success; exact response schema and current handler statuses not re-verified. |

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`GET, OPTIONS /api/GetEnumsForUI`](#endpoint-get-options-api-getenumsforui) | Returns UI enum values. | Query: `enumName` (optional), `directReturn` (optional boolean). The older `entity` query parameter is not read by the current handler. | `200`: enum dictionary; `directReturn=true` for a known single enum returns its value directly. Unknown enum returns an `error` property. `500` on handler error. |
| [`GET, POST, OPTIONS /api/Login`](#endpoint-get-post-options-api-login) | Returns current-user information via Graph. | GET has no parsed query/body; POST body behavior not verified. | Not verified; review the target service contract. |
| [`GET /api/GetSetting`](#endpoint-get-api-getsetting) | Retrieves one setting. | Query: `settingId` and `groupId` required. | `200`: setting object with null/empty/default values removed; `400` missing values; `404 { error, settingId, groupId }`; `500 { error, details, settingId, groupId }`. |
| [`GET /api/GetSettings`](#endpoint-get-api-getsettings) | Retrieves settings for a group. | Query: `groupId` required. | `200`: array of setting objects with null/empty/default values removed; `400` missing group; `404 { error, groupId }` when none; `500 { error, details, groupId }`. |
| [`GET, OPTIONS /api/GetSettingTypes`](#endpoint-get-options-api-getsettingtypes) | Returns metadata for setting entity types. | No query/body confirmed. | `200 { success, count, settingTypes }`; each item includes entity/type identity, name/description, flags, help text, scope and related metadata. `500` on assembly/processing failure. |
| [`GET, OPTIONS /api/GetLaunchTypes`](#endpoint-get-options-api-getlaunchtypes) | Returns launch entity type metadata. | Query/body: Not verified. | Success schema/status: Not fully verified. |
| [`GET, OPTIONS /api/GetRequestTypes`](#endpoint-get-options-api-getrequesttypes) | Returns metadata for selectable fields on request entity types. | No query/body confirmed. | `200 { success, requestTypes }`; each type includes `entityType`, `name`, and `properties` metadata. `500` if assembly lookup fails or processing errors. |
| [`GET, OPTIONS /api/GetJobResultTypeMetadata`](#endpoint-get-options-api-getjobresulttypemetadata) | Returns job result contract metadata. | Query/body: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetHelp`](#endpoint-get-options-api-gethelp) | Returns setting/help metadata. | Query/body: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetSettingTypeMetadata`](#endpoint-get-options-api-getsettingtypemetadata) | Returns property metadata for a setting type. | Query: `settingType` optional; empty value behavior should be checked in the handler. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetSettingValue`](#endpoint-get-options-api-getsettingvalue) | Resolves a setting value by group and setting. | Query: `groupId` (required GUID), `settingId` (required), `entityType` (optional), `searchScope` (defaults to `AllDefaults`), `useDefault` (optional boolean). | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetJobProfiles`](#endpoint-get-options-api-getjobprofiles) | Returns group JobProfile settings. | Query: `groupId` optional per existing documentation; exact handler behavior should be rechecked. | Success record schema/status: Not fully verified. |
| [`GET, OPTIONS /api/GetRequestCardJobProfiles`](#endpoint-get-options-api-getrequestcardjobprofiles) | Lists JobProfiles associated with request cards. | Query/body: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/UpdateRequestCardJobProfiles`](#endpoint-post-options-api-updaterequestcardjobprofiles) | Updates request-card JobProfile associations. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetLaunchTemplate`](#endpoint-get-options-api-getlaunchtemplate) | Retrieves a launch template. | Parameters/body: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/ValidateLaunchTemplate`](#endpoint-post-options-api-validatelaunchtemplate) | Validates a launch template. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/GetTemplateSettingsOverview`](#endpoint-post-options-api-gettemplatesettingsoverview) | Retrieves template settings overview. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/AssignTemplateSetting`](#endpoint-post-options-api-assigntemplatesetting) | Assigns a template setting. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetAvailableLicenses`](#endpoint-get-options-api-getavailablelicenses) | Retrieves available Microsoft Graph SKU licenses. | No parameters/body. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetARMRegions`](#endpoint-get-options-api-getarmregions) | Returns configured ARM subscription regions. | No parameters/body. | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/RefreshJobProfileVMSizes`](#endpoint-post-options-api-refreshjobprofilevmsizes) | Queries VM-size candidates for a selected region; does not persist them. | JSON body requires `Location`; optional `AvdDeployableOnly`, `NameContains`, `Family`, `Architecture`, `MinCores`, `MaxCores`, `MinMemoryInMB`, `MaxMemoryInMB`. | Not verified; review the target service contract. |

## Enrollment group and directory APIs

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`GET, OPTIONS /api/GetEnrollGroupsOverview`](#endpoint-get-options-api-getenrollgroupsoverview) | Returns enrollment group overview and request counts. | Query: `monthsBack` (optional positive integer; defaults to 12), `userId` (optional). | Success schema/status: Not fully verified. |
| [`GET, OPTIONS /api/GetAssignedGroups`](#endpoint-get-options-api-getassignedgroups) | Retrieves groups assigned to the caller/context. | Parameters/body: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/SearchEntraGroups`](#endpoint-get-options-api-searchentragroups) | Searches Entra groups. | Query schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/ValidateEnrollGroup`](#endpoint-post-options-api-validateenrollgroup) | Validates enrollment group settings. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/CreateEnrollGroup`](#endpoint-post-options-api-createenrollgroup) | Creates an enrollment group. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/AddGroupOwnersWithRegistration`](#endpoint-post-options-api-addgroupownerswithregistration) | Adds group owners with registration metadata. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/RemoveGroupOwnerWithRegistration`](#endpoint-post-options-api-removegroupownerwithregistration) | Removes a registered group owner. | Body schema: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetGroupOwnersWithRegistration`](#endpoint-get-options-api-getgroupownerswithregistration) | Retrieves registered group owners. | Query schema: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetUsers`](#endpoint-get-options-api-getusers) | Retrieves users by group/type/search. | Query: `groupIdOrName` (optional), `userType` (optional, defaults to 1), `search` (optional), per existing endpoint doc; re-verify parsing in handler before relying on this schema. | Existing docs claim `200` user array and `404` when none; exact current response schema/status not fully verified. |
| [`GET, OPTIONS /api/GetUserInfo`](#endpoint-get-options-api-getuserinfo) | Retrieves user profile information. | Query: `userId` (required) per existing doc; exact current validation not verified. | Existing docs claim `200` profile and `404` not found; exact schema/status not fully verified. |
| [`GET, OPTIONS /api/GetCloudW365Licenses`](#endpoint-get-options-api-getcloudw365licenses) | Retrieves Cloud PC/W365 license data. | No parameters documented; handler details not fully verified. | Existing docs describe a license array; exact current schema/status not fully verified. |
| [`GET /api/HasCloudPC`, `GET /api/GetCloudPCById`, `GET /api/HasSpecificCloudPC`](#endpoint-get-api-hascloudpc-get-api-getcloudpcbyid-get-api-hasspecificcloudpc) | Cloud PC lookup/ownership checks. | Existing docs describe `userId`, `cloudPcId`; current parsing not re-verified. | Existing docs describe result objects; exact schemas/statuses not verified. |
| [`GET, OPTIONS /api/GetApprovers`](#endpoint-get-options-api-getapprovers) | Retrieves approver data for a group and setting. | Query: `groupId` (required GUID), `settingId` (required). | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetMessage`](#endpoint-get-options-api-getmessage) | Retrieves message data for a group and setting. | Query: `groupId` (required GUID), `settingId` (required). | Not verified; review the target service contract. |

[Return to table of contents](#table-of-contents)

## Launch execution and status APIs

[Return to table of contents](#table-of-contents)

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`GET, OPTIONS /api/GetLaunchHierarchy`](#endpoint-get-options-api-getlaunchhierarchy) | Returns launch hierarchy for a request. | Query: `requestId` (required). | Success: launch tree; each launch item includes identity/status and entity-specific fields per existing documentation. Error schema/status not fully re-verified. |
| [`GET, OPTIONS /api/PreviewLaunchCreation`](#endpoint-get-options-api-previewlaunchcreation) | Previews launch creation for a request. | Query schema: Not verified. | Success/error schema/status: Not verified. |
| [`GET, OPTIONS /api/GetRequestExecutionOverview`](#endpoint-get-options-api-getrequestexecutionoverview) | Returns execution overview. | Query: `requestId` required; `launchId`, `processId` optional per existing documentation. | Response includes execution overview; exact schema/status not fully re-verified. |
| [`POST, OPTIONS /api/RunLaunch`](#endpoint-post-options-api-runlaunch) | Queues a manual launch execution. | Existing documentation describes JSON `launchID` (required), `setStatus`, `restart`, `pollingTimeoutMinutes` (1–1440, default 60); verify against current handler before relying on it. | Existing documentation describes a queued execution and `processId`; exact current response/status not re-verified. |
| [`POST, OPTIONS /api/ReleaseManualExecutionClaim`](#endpoint-post-options-api-releasemanualexecutionclaim) | Releases a manual execution claim. | JSON body fields: `requestId`, `ownerType`, `ownerId`, positive `ownershipGeneration`, and `confirmed: true` are required. | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/CancelQueuedManualExecution`](#endpoint-post-options-api-cancelqueuedmanualexecution) | Cancels a queued manual execution. | JSON body fields: request/execution identifiers, ownership generation, and confirmation are documented in the handler; exact field list not fully checked here. | `409` may be returned when execution cannot be canceled because it is no longer queued; other status/response details not fully verified. |
| [`DELETE, OPTIONS /api/DeleteManualExecutionResults`](#endpoint-delete-options-api-deletemanualexecutionresults) | Deletes manual execution result artifacts. | Existing docs describe query `requestId` and `processId`; verify current handler. | Success/error schema/status not fully re-verified. Destructive operation. |
| [`GET, OPTIONS /api/GetSchedulerData`](#endpoint-get-options-api-getschedulerdata) | Returns scheduler-related data. | Query/body: Not verified. | Success schema/status: Not verified. |
| [`GET, OPTIONS /api/GetRequestCountsByCategory`](#endpoint-get-options-api-getrequestcountsbycategory) | Returns request counts by category. | Query schema: Not verified. | Success schema/status: Not verified. |
| [`PUT, OPTIONS /api/UpdateStatus`](#endpoint-put-options-api-updatestatus) | Updates entity status. | Body/query schema: Not verified. | Success schema/status: Not verified. |
| [`POST, OPTIONS /api/SetLaunchSetting`](#endpoint-post-options-api-setlaunchsetting) | Sets or updates one launch setting. | JSON body requires `launchID`, `name`, and `value`; `inputType` is optional. `value` may be a JSON scalar, array, or object. | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetLaunchSetting`](#endpoint-get-options-api-getlaunchsetting) | Reads one launch setting. | Query: `launchID` and `name` required. | `200`: result from `Launches.GetLaunchSetting`; `400` missing parameter; `404 { error }` when service returns an error result; `500 { error, details }`. |
| [`GET, OPTIONS /api/GetLaunchSettings`](#endpoint-get-options-api-getlaunchsettings) | Reads all settings for a launch. | Query: `launchID` required. | `200`: result from `Launches.GetLaunchSettings`; `400` missing launch ID; `404 { error }` when service returns an error result; `500 { error, details }`. |
| [`DELETE, POST, OPTIONS /api/DeleteRequestWithLaunches`](#endpoint-delete-post-options-api-deleterequestwithlaunches) | Deletes a request and related launches. | Request schema: Not verified. | Success schema/status: Not verified. Destructive operation. |
| [`DELETE, POST, OPTIONS /api/DeleteLaunchesFromRequest`](#endpoint-delete-post-options-api-deletelaunchesfromrequest) | Deletes launch records for a request. | Request schema: Not verified. | Success schema/status: Not verified. Destructive operation. |

## Approval APIs

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`GET, OPTIONS /api/GetApprovalReview`](#endpoint-get-options-api-getapprovalreview) | Retrieves review choices/outcome for an approval launch. | Query: `launchId` (required). | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/SubmitManualApprovalResult`](#endpoint-post-options-api-submitmanualapprovalresult) | Submits a manual approval result. | JSON body: `launchId` and `result` are required strings. | `400` missing/invalid configured result; `404` launch missing; `409` already completed/not pending; success response and remaining statuses not fully verified. |
| [`GET, POST /api/ApprovalCallback`](#endpoint-get-post-api-approvalcallback) | Handles an approval callback. | Request schema: Not verified. | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/SubmitApprovalResult`](#endpoint-post-options-api-submitapprovalresult) | Submits an approver/admin result. | Body schema: Not fully verified. | Not verified; review the target service contract. |

[Return to table of contents](#table-of-contents)

## Notification APIs

[Return to table of contents](#table-of-contents)

| Method and route | Purpose | Parameters / request schema | Response schema and status codes |
|---|---|---|---|
| [`GET, OPTIONS /api/GetNotifications`](#endpoint-get-options-api-getnotifications) | Lists notifications for the current user with paging/filtering. | Query: `pageSize` (1–100; invalid values reset to 10), `continuationToken`, `unreadOnly`, `includeAdminRole`, `groupId` (optional GUID). | Not verified; review the target service contract. |
| [`GET, OPTIONS /api/GetUnreadNotificationCount`](#endpoint-get-options-api-getunreadnotificationcount) | Gets the current user's unread count. | No query/body confirmed. | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/MarkNotificationAsRead`](#endpoint-post-options-api-marknotificationasread) | Marks one notification as read for the current user. | Query: `id` (required). | Not verified; review the target service contract. |
| [`POST, OPTIONS /api/MarkAllNotificationsAsRead`](#endpoint-post-options-api-markallnotificationsasread) | Marks current user's notifications as read. | Query/body: Not verified. | Success/error response schema not fully verified. |
| [`POST, OPTIONS /api/SendNotification`](#endpoint-post-options-api-sendnotification) | Sends a notification. | Body schema: Not verified. | Success/error schema/status not fully verified. |
| [`POST, OPTIONS /api/SendNotificationToAdmin`](#endpoint-post-options-api-sendnotificationtoadmin) | Sends a notification to administrators. | Body schema: Not verified. | Success/error schema/status not fully verified. |
| [`GET, OPTIONS /api/GetJobProfileCheckStatus`](#endpoint-get-options-api-getjobprofilecheckstatus) | Gets JobProfile check status. | Query schema: Not verified. | Success/error schema/status not fully verified. |
| [`POST, OPTIONS /api/RecheckJobProfile`](#endpoint-post-options-api-recheckjobprofile) | Requests a JobProfile recheck. | Body schema: Not verified. | Success/error schema/status not fully verified. |
| [`POST, OPTIONS /api/CompleteJobProfileCheck`](#endpoint-post-options-api-completejobprofilecheck) | Completes a JobProfile check. | Body schema: Not verified. | Success/error schema/status not fully verified. |

[Return to table of contents](#table-of-contents)

## Legacy and test routes

[Return to table of contents](#table-of-contents)

This reference covers only the reviewed endpoint set. Legacy, diagnostic, test-data, and seed routes are intentionally omitted. Their omission does not establish whether a route is present in any particular deployment.

## Maintenance

[Return to table of contents](#table-of-contents)

When changing an API endpoint, update this reference alongside the approved source. Verify method, route, request and response details against that source. Keep examples synthetic; do not include tenant IDs, personal data, credentials, or secrets.

## Endpoint details

[Return to table of contents](#table-of-contents)

### `GET /api/AppVersion`
{: #endpoint-get-api-appversion }

**Purpose:** Returns the application version.

**Parameters / request schema:** No parameters or body.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET /api/Get365EnrollGroups`
{: #endpoint-get-api-get365enrollgroups }

**Purpose:** Lists Enroll365 groups, optionally filtered and enriched with counts.

**Parameters / request schema:** Query: `userId` (optional), `includeCounts` (optional boolean), `monthsBack` (optional positive integer; defaults to 12).

**Response schema and status codes:** `200`: JSON response from group lookup (the exact shape depends on `includeCounts`; full schema not verified). `404` when lookup returns null. Other error statuses not fully verified.

### `GET, OPTIONS /api/GetRequestCards`
{: #endpoint-get-options-api-getrequestcards }

**Purpose:** Returns request-card settings, optionally scoped by group.

**Parameters / request schema:** Query: `groupIds` (optional comma-separated GUIDs).

**Response schema and status codes:** `200`: array of request-card records (exact projected fields not verified). Error response schema/statuses not fully verified.

### `POST, OPTIONS /api/CreateRequest`
{: #endpoint-post-options-api-createrequest }

**Purpose:** Creates a request from a selected request card.

**Parameters / request schema:** JSON body. Verified fields parsed by the handler: required `requestCardId`, `userId`; `groupId`, `username`, `userType`, `enrollOnDate`, `revokeOnDate`, `jobProfile`, `environmentType`, `testMode`, `notifyAdmin`, `forceCreate`, `requestorId`, `requestorDisplayName` are also read. Exact conditional requirements and types beyond those names: verify the handler before relying on them.

**Response schema and status codes:** `400` for missing body, invalid JSON, required-field or validation failures; error objects include `error` and often `code`/`field`. Success body and final status not verified in this inspection.

### `POST, OPTIONS /api/CreateLaunch`
{: #endpoint-post-options-api-createlaunch }

**Purpose:** Creates launch entities for an existing request.

**Parameters / request schema:** `requestID` in query or JSON body (`requestID`, `requestId`, or `requestid`).

**Response schema and status codes:** `200`: result object; source documentation says `entities` maps created workflow node IDs to launch record IDs. `400` validation/service errors; `500` unexpected failure. Exact success schema should be rechecked against `Launches.CreateLaunch`.

### `POST /api/StartWorkflow`
{: #endpoint-post-api-startworkflow }

**Purpose:** Starts a workflow.

**Parameters / request schema:** Request body/parameters: Not verified here.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetInProgressRequestsWithLaunches`
{: #endpoint-get-options-api-getinprogressrequestswithlaunches }

**Purpose:** Returns in-progress requests and launch data.

**Parameters / request schema:** Query: `groupIds` (optional comma-separated GUIDs), `skipAuxiliaryTypes` (optional boolean).

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetLaunchProgressForRequest`
{: #endpoint-get-options-api-getlaunchprogressforrequest }

**Purpose:** Returns launch progress for one request.

**Parameters / request schema:** Function parameter `requestID` (required); `skipAuxiliaryTypes` query (optional boolean). The default route is `/api/GetLaunchProgressForRequest`, but the attribute has no route template for `requestID`; runtime binding of that parameter requires deployment verification.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetLaunchDetailsWithTasklogs`
{: #endpoint-get-options-api-getlaunchdetailswithtasklogs }

**Purpose:** Returns launch details and task logs.

**Parameters / request schema:** Function parameter `launchID` plus query `requestID` (required). The default route is `/api/GetLaunchDetailsWithTasklogs`, but the attribute has no route template for `launchID`; runtime binding of that parameter requires deployment verification.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetTemplateSteps`
{: #endpoint-get-options-api-gettemplatesteps }

**Purpose:** Returns ordered approval/notification workflow steps.

**Parameters / request schema:** Query: `templateId` required.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetEntitiesByStatusCategory`
{: #endpoint-get-options-api-getentitiesbystatuscategory }

**Purpose:** Returns entities grouped/filtered by status category.

**Parameters / request schema:** Query/body schema: Not verified.

**Response schema and status codes:** Success schema and status codes: Not verified.

### `POST, OPTIONS /api/AddEntity`
{: #endpoint-post-options-api-addentity }

**Purpose:** Creates a typed database entity.

**Parameters / request schema:** JSON body required. `entitytype` can be supplied in the query or as `entitytype`/`EntityType` in JSON; remaining fields are entity-specific.

**Response schema and status codes:** `400` for missing/invalid body, missing/unknown entity type, or entity creation failure; success response fields and database error statuses are not fully verified.

### `GET, OPTIONS /api/GetEntities`
{: #endpoint-get-options-api-getentities }

**Purpose:** Queries entity records.

**Parameters / request schema:** Query: `entity` required; `filter`, `columns`, `nextpageid` optional; `pagesize` defaults to 50. For `settings`, projected columns may be augmented with audit fields.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetEntity`
{: #endpoint-get-options-api-getentity }

**Purpose:** Reads one entity record.

**Parameters / request schema:** Query: `entitytype` required, plus `id` or both legacy `partitionKey` and `rowKey`.

**Response schema and status codes:** `200`: entity object; `400` invalid/missing identity; `404 { error: "Record not found" }`; `500 { error, details }`.

### `PUT, OPTIONS /api/UpdateEntity`
{: #endpoint-put-options-api-updateentity }

**Purpose:** Partially updates an entity.

**Parameters / request schema:** JSON body required; `entitytype` and `ID` can be read from query/body (entity payload is type-specific).

**Response schema and status codes:** Not verified; review the target service contract.

### `DELETE, OPTIONS /api/DeleteEntity`
{: #endpoint-delete-options-api-deleteentity }

**Purpose:** Soft-deletes one entity.

**Parameters / request schema:** Query `entitytype` and `id`, or body values `entitytype` and `entityid`.

**Response schema and status codes:** Not verified; review the target service contract.

### `DELETE, OPTIONS /api/DeleteGroupSettings`
{: #endpoint-delete-options-api-deletegroupsettings }

**Purpose:** Soft-deletes settings for a group.

**Parameters / request schema:** `groupId` query or JSON body; required GUID.

**Response schema and status codes:** Not verified; review the target service contract.

### `DELETE, OPTIONS /api/PurgeEntities`
{: #endpoint-delete-options-api-purgeentities }

**Purpose:** Permanently purges entities or soft-deleted records.

**Parameters / request schema:** Query/body schema not re-verified. Existing API docs describe `entity`, optional `id` or `toDate`, and optional `forced`; verify against handler before use.

**Response schema and status codes:** Destructive operation. Response/status schema not fully verified.

### `PATCH, OPTIONS /api/RestoreEntity`
{: #endpoint-patch-options-api-restoreentity }

**Purpose:** Restores a soft-deleted entity.

**Parameters / request schema:** Query/body schema not re-verified. Existing API docs describe entity type and ID.

**Response schema and status codes:** Success/error schema/status not fully verified.

### `GET, OPTIONS /api/GetSettingsByGroup`
{: #endpoint-get-options-api-getsettingsbygroup }

**Purpose:** Retrieves settings for one group.

**Parameters / request schema:** Query: `groupId` required GUID; `filter`, `columns` optional.

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/InitAzure`
{: #endpoint-post-options-api-initazure }

**Purpose:** Initializes Azure Storage tables.

**Parameters / request schema:** No body documented; recheck handler before relying on that.

**Response schema and status codes:** Existing docs describe `200` success and `207` partial success; exact response schema and current handler statuses not re-verified.

### `GET, OPTIONS /api/GetEnumsForUI`
{: #endpoint-get-options-api-getenumsforui }

**Purpose:** Returns UI enum values.

**Parameters / request schema:** Query: `enumName` (optional), `directReturn` (optional boolean). The older `entity` query parameter is not read by the current handler.

**Response schema and status codes:** `200`: enum dictionary; `directReturn=true` for a known single enum returns its value directly. Unknown enum returns an `error` property. `500` on handler error.

### `GET, POST, OPTIONS /api/Login`
{: #endpoint-get-post-options-api-login }

**Purpose:** Returns current-user information via Graph.

**Parameters / request schema:** GET has no parsed query/body; POST body behavior not verified.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET /api/GetSetting`
{: #endpoint-get-api-getsetting }

**Purpose:** Retrieves one setting.

**Parameters / request schema:** Query: `settingId` and `groupId` required.

**Response schema and status codes:** `200`: setting object with null/empty/default values removed; `400` missing values; `404 { error, settingId, groupId }`; `500 { error, details, settingId, groupId }`.

### `GET /api/GetSettings`
{: #endpoint-get-api-getsettings }

**Purpose:** Retrieves settings for a group.

**Parameters / request schema:** Query: `groupId` required.

**Response schema and status codes:** `200`: array of setting objects with null/empty/default values removed; `400` missing group; `404 { error, groupId }` when none; `500 { error, details, groupId }`.

### `GET, OPTIONS /api/GetSettingTypes`
{: #endpoint-get-options-api-getsettingtypes }

**Purpose:** Returns metadata for setting entity types.

**Parameters / request schema:** No query/body confirmed.

**Response schema and status codes:** `200 { success, count, settingTypes }`; each item includes entity/type identity, name/description, flags, help text, scope and related metadata. `500` on assembly/processing failure.

### `GET, OPTIONS /api/GetLaunchTypes`
{: #endpoint-get-options-api-getlaunchtypes }

**Purpose:** Returns launch entity type metadata.

**Parameters / request schema:** Query/body: Not verified.

**Response schema and status codes:** Success schema/status: Not fully verified.

### `GET, OPTIONS /api/GetRequestTypes`
{: #endpoint-get-options-api-getrequesttypes }

**Purpose:** Returns metadata for selectable fields on request entity types.

**Parameters / request schema:** No query/body confirmed.

**Response schema and status codes:** `200 { success, requestTypes }`; each type includes `entityType`, `name`, and `properties` metadata. `500` if assembly lookup fails or processing errors.

### `GET, OPTIONS /api/GetJobResultTypeMetadata`
{: #endpoint-get-options-api-getjobresulttypemetadata }

**Purpose:** Returns job result contract metadata.

**Parameters / request schema:** Query/body: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetHelp`
{: #endpoint-get-options-api-gethelp }

**Purpose:** Returns setting/help metadata.

**Parameters / request schema:** Query/body: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetSettingTypeMetadata`
{: #endpoint-get-options-api-getsettingtypemetadata }

**Purpose:** Returns property metadata for a setting type.

**Parameters / request schema:** Query: `settingType` optional; empty value behavior should be checked in the handler.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetSettingValue`
{: #endpoint-get-options-api-getsettingvalue }

**Purpose:** Resolves a setting value by group and setting.

**Parameters / request schema:** Query: `groupId` (required GUID), `settingId` (required), `entityType` (optional), `searchScope` (defaults to `AllDefaults`), `useDefault` (optional boolean).

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetJobProfiles`
{: #endpoint-get-options-api-getjobprofiles }

**Purpose:** Returns group JobProfile settings.

**Parameters / request schema:** Query: `groupId` optional per existing documentation; exact handler behavior should be rechecked.

**Response schema and status codes:** Success record schema/status: Not fully verified.

### `GET, OPTIONS /api/GetRequestCardJobProfiles`
{: #endpoint-get-options-api-getrequestcardjobprofiles }

**Purpose:** Lists JobProfiles associated with request cards.

**Parameters / request schema:** Query/body: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/UpdateRequestCardJobProfiles`
{: #endpoint-post-options-api-updaterequestcardjobprofiles }

**Purpose:** Updates request-card JobProfile associations.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetLaunchTemplate`
{: #endpoint-get-options-api-getlaunchtemplate }

**Purpose:** Retrieves a launch template.

**Parameters / request schema:** Parameters/body: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/ValidateLaunchTemplate`
{: #endpoint-post-options-api-validatelaunchtemplate }

**Purpose:** Validates a launch template.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/GetTemplateSettingsOverview`
{: #endpoint-post-options-api-gettemplatesettingsoverview }

**Purpose:** Retrieves template settings overview.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/AssignTemplateSetting`
{: #endpoint-post-options-api-assigntemplatesetting }

**Purpose:** Assigns a template setting.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetAvailableLicenses`
{: #endpoint-get-options-api-getavailablelicenses }

**Purpose:** Retrieves available Microsoft Graph SKU licenses.

**Parameters / request schema:** No parameters/body.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetARMRegions`
{: #endpoint-get-options-api-getarmregions }

**Purpose:** Returns configured ARM subscription regions.

**Parameters / request schema:** No parameters/body.

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/RefreshJobProfileVMSizes`
{: #endpoint-post-options-api-refreshjobprofilevmsizes }

**Purpose:** Queries VM-size candidates for a selected region; does not persist them.

**Parameters / request schema:** JSON body requires `Location`; optional `AvdDeployableOnly`, `NameContains`, `Family`, `Architecture`, `MinCores`, `MaxCores`, `MinMemoryInMB`, `MaxMemoryInMB`.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetEnrollGroupsOverview`
{: #endpoint-get-options-api-getenrollgroupsoverview }

**Purpose:** Returns enrollment group overview and request counts.

**Parameters / request schema:** Query: `monthsBack` (optional positive integer; defaults to 12), `userId` (optional).

**Response schema and status codes:** Success schema/status: Not fully verified.

### `GET, OPTIONS /api/GetAssignedGroups`
{: #endpoint-get-options-api-getassignedgroups }

**Purpose:** Retrieves groups assigned to the caller/context.

**Parameters / request schema:** Parameters/body: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/SearchEntraGroups`
{: #endpoint-get-options-api-searchentragroups }

**Purpose:** Searches Entra groups.

**Parameters / request schema:** Query schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/ValidateEnrollGroup`
{: #endpoint-post-options-api-validateenrollgroup }

**Purpose:** Validates enrollment group settings.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/CreateEnrollGroup`
{: #endpoint-post-options-api-createenrollgroup }

**Purpose:** Creates an enrollment group.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/AddGroupOwnersWithRegistration`
{: #endpoint-post-options-api-addgroupownerswithregistration }

**Purpose:** Adds group owners with registration metadata.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/RemoveGroupOwnerWithRegistration`
{: #endpoint-post-options-api-removegroupownerwithregistration }

**Purpose:** Removes a registered group owner.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetGroupOwnersWithRegistration`
{: #endpoint-get-options-api-getgroupownerswithregistration }

**Purpose:** Retrieves registered group owners.

**Parameters / request schema:** Query schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetUsers`
{: #endpoint-get-options-api-getusers }

**Purpose:** Retrieves users by group/type/search.

**Parameters / request schema:** Query: `groupIdOrName` (optional), `userType` (optional, defaults to 1), `search` (optional), per existing endpoint doc; re-verify parsing in handler before relying on this schema.

**Response schema and status codes:** Existing docs claim `200` user array and `404` when none; exact current response schema/status not fully verified.

### `GET, OPTIONS /api/GetUserInfo`
{: #endpoint-get-options-api-getuserinfo }

**Purpose:** Retrieves user profile information.

**Parameters / request schema:** Query: `userId` (required) per existing doc; exact current validation not verified.

**Response schema and status codes:** Existing docs claim `200` profile and `404` not found; exact schema/status not fully verified.

### `GET, OPTIONS /api/GetCloudW365Licenses`
{: #endpoint-get-options-api-getcloudw365licenses }

**Purpose:** Retrieves Cloud PC/W365 license data.

**Parameters / request schema:** No parameters documented; handler details not fully verified.

**Response schema and status codes:** Existing docs describe a license array; exact current schema/status not fully verified.

### `GET /api/HasCloudPC`, `GET /api/GetCloudPCById`, `GET /api/HasSpecificCloudPC`
{: #endpoint-get-api-hascloudpc-get-api-getcloudpcbyid-get-api-hasspecificcloudpc }

**Purpose:** Cloud PC lookup/ownership checks.

**Parameters / request schema:** Existing docs describe `userId`, `cloudPcId`; current parsing not re-verified.

**Response schema and status codes:** Existing docs describe result objects; exact schemas/statuses not verified.

### `GET, OPTIONS /api/GetApprovers`
{: #endpoint-get-options-api-getapprovers }

**Purpose:** Retrieves approver data for a group and setting.

**Parameters / request schema:** Query: `groupId` (required GUID), `settingId` (required).

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetMessage`
{: #endpoint-get-options-api-getmessage }

**Purpose:** Retrieves message data for a group and setting.

**Parameters / request schema:** Query: `groupId` (required GUID), `settingId` (required).

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetLaunchHierarchy`
{: #endpoint-get-options-api-getlaunchhierarchy }

**Purpose:** Returns launch hierarchy for a request.

**Parameters / request schema:** Query: `requestId` (required).

**Response schema and status codes:** Success: launch tree; each launch item includes identity/status and entity-specific fields per existing documentation. Error schema/status not fully re-verified.

### `GET, OPTIONS /api/PreviewLaunchCreation`
{: #endpoint-get-options-api-previewlaunchcreation }

**Purpose:** Previews launch creation for a request.

**Parameters / request schema:** Query schema: Not verified.

**Response schema and status codes:** Success/error schema/status: Not verified.

### `GET, OPTIONS /api/GetRequestExecutionOverview`
{: #endpoint-get-options-api-getrequestexecutionoverview }

**Purpose:** Returns execution overview.

**Parameters / request schema:** Query: `requestId` required; `launchId`, `processId` optional per existing documentation.

**Response schema and status codes:** Response includes execution overview; exact schema/status not fully re-verified.

### `POST, OPTIONS /api/RunLaunch`
{: #endpoint-post-options-api-runlaunch }

**Purpose:** Queues a manual launch execution.

**Parameters / request schema:** Existing documentation describes JSON `launchID` (required), `setStatus`, `restart`, `pollingTimeoutMinutes` (1–1440, default 60); verify against current handler before relying on it.

**Response schema and status codes:** Existing documentation describes a queued execution and `processId`; exact current response/status not re-verified.

### `POST, OPTIONS /api/ReleaseManualExecutionClaim`
{: #endpoint-post-options-api-releasemanualexecutionclaim }

**Purpose:** Releases a manual execution claim.

**Parameters / request schema:** JSON body fields: `requestId`, `ownerType`, `ownerId`, positive `ownershipGeneration`, and `confirmed: true` are required.

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/CancelQueuedManualExecution`
{: #endpoint-post-options-api-cancelqueuedmanualexecution }

**Purpose:** Cancels a queued manual execution.

**Parameters / request schema:** JSON body fields: request/execution identifiers, ownership generation, and confirmation are documented in the handler; exact field list not fully checked here.

**Response schema and status codes:** `409` may be returned when execution cannot be canceled because it is no longer queued; other status/response details not fully verified.

### `DELETE, OPTIONS /api/DeleteManualExecutionResults`
{: #endpoint-delete-options-api-deletemanualexecutionresults }

**Purpose:** Deletes manual execution result artifacts.

**Parameters / request schema:** Existing docs describe query `requestId` and `processId`; verify current handler.

**Response schema and status codes:** Success/error schema/status not fully re-verified. Destructive operation.

### `GET, OPTIONS /api/GetSchedulerData`
{: #endpoint-get-options-api-getschedulerdata }

**Purpose:** Returns scheduler-related data.

**Parameters / request schema:** Query/body: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `GET, OPTIONS /api/GetRequestCountsByCategory`
{: #endpoint-get-options-api-getrequestcountsbycategory }

**Purpose:** Returns request counts by category.

**Parameters / request schema:** Query schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `PUT, OPTIONS /api/UpdateStatus`
{: #endpoint-put-options-api-updatestatus }

**Purpose:** Updates entity status.

**Parameters / request schema:** Body/query schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified.

### `POST, OPTIONS /api/SetLaunchSetting`
{: #endpoint-post-options-api-setlaunchsetting }

**Purpose:** Sets or updates one launch setting.

**Parameters / request schema:** JSON body requires `launchID`, `name`, and `value`; `inputType` is optional. `value` may be a JSON scalar, array, or object.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetLaunchSetting`
{: #endpoint-get-options-api-getlaunchsetting }

**Purpose:** Reads one launch setting.

**Parameters / request schema:** Query: `launchID` and `name` required.

**Response schema and status codes:** `200`: result from `Launches.GetLaunchSetting`; `400` missing parameter; `404 { error }` when service returns an error result; `500 { error, details }`.

### `GET, OPTIONS /api/GetLaunchSettings`
{: #endpoint-get-options-api-getlaunchsettings }

**Purpose:** Reads all settings for a launch.

**Parameters / request schema:** Query: `launchID` required.

**Response schema and status codes:** `200`: result from `Launches.GetLaunchSettings`; `400` missing launch ID; `404 { error }` when service returns an error result; `500 { error, details }`.

### `DELETE, POST, OPTIONS /api/DeleteRequestWithLaunches`
{: #endpoint-delete-post-options-api-deleterequestwithlaunches }

**Purpose:** Deletes a request and related launches.

**Parameters / request schema:** Request schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified. Destructive operation.

### `DELETE, POST, OPTIONS /api/DeleteLaunchesFromRequest`
{: #endpoint-delete-post-options-api-deletelaunchesfromrequest }

**Purpose:** Deletes launch records for a request.

**Parameters / request schema:** Request schema: Not verified.

**Response schema and status codes:** Success schema/status: Not verified. Destructive operation.

### `GET, OPTIONS /api/GetApprovalReview`
{: #endpoint-get-options-api-getapprovalreview }

**Purpose:** Retrieves review choices/outcome for an approval launch.

**Parameters / request schema:** Query: `launchId` (required).

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/SubmitManualApprovalResult`
{: #endpoint-post-options-api-submitmanualapprovalresult }

**Purpose:** Submits a manual approval result.

**Parameters / request schema:** JSON body: `launchId` and `result` are required strings.

**Response schema and status codes:** `400` missing/invalid configured result; `404` launch missing; `409` already completed/not pending; success response and remaining statuses not fully verified.

### `GET, POST /api/ApprovalCallback`
{: #endpoint-get-post-api-approvalcallback }

**Purpose:** Handles an approval callback.

**Parameters / request schema:** Request schema: Not verified.

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/SubmitApprovalResult`
{: #endpoint-post-options-api-submitapprovalresult }

**Purpose:** Submits an approver/admin result.

**Parameters / request schema:** Body schema: Not fully verified.

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetNotifications`
{: #endpoint-get-options-api-getnotifications }

**Purpose:** Lists notifications for the current user with paging/filtering.

**Parameters / request schema:** Query: `pageSize` (1–100; invalid values reset to 10), `continuationToken`, `unreadOnly`, `includeAdminRole`, `groupId` (optional GUID).

**Response schema and status codes:** Not verified; review the target service contract.

### `GET, OPTIONS /api/GetUnreadNotificationCount`
{: #endpoint-get-options-api-getunreadnotificationcount }

**Purpose:** Gets the current user's unread count.

**Parameters / request schema:** No query/body confirmed.

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/MarkNotificationAsRead`
{: #endpoint-post-options-api-marknotificationasread }

**Purpose:** Marks one notification as read for the current user.

**Parameters / request schema:** Query: `id` (required).

**Response schema and status codes:** Not verified; review the target service contract.

### `POST, OPTIONS /api/MarkAllNotificationsAsRead`
{: #endpoint-post-options-api-markallnotificationsasread }

**Purpose:** Marks current user's notifications as read.

**Parameters / request schema:** Query/body: Not verified.

**Response schema and status codes:** Success/error response schema not fully verified.

### `POST, OPTIONS /api/SendNotification`
{: #endpoint-post-options-api-sendnotification }

**Purpose:** Sends a notification.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success/error schema/status not fully verified.

### `POST, OPTIONS /api/SendNotificationToAdmin`
{: #endpoint-post-options-api-sendnotificationtoadmin }

**Purpose:** Sends a notification to administrators.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success/error schema/status not fully verified.

### `GET, OPTIONS /api/GetJobProfileCheckStatus`
{: #endpoint-get-options-api-getjobprofilecheckstatus }

**Purpose:** Gets JobProfile check status.

**Parameters / request schema:** Query schema: Not verified.

**Response schema and status codes:** Success/error schema/status not fully verified.

### `POST, OPTIONS /api/RecheckJobProfile`
{: #endpoint-post-options-api-recheckjobprofile }

**Purpose:** Requests a JobProfile recheck.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success/error schema/status not fully verified.

### `POST, OPTIONS /api/CompleteJobProfileCheck`
{: #endpoint-post-options-api-completejobprofilecheck }

**Purpose:** Completes a JobProfile check.

**Parameters / request schema:** Body schema: Not verified.

**Response schema and status codes:** Success/error schema/status not fully verified.
