# 1. ドメインモデル概要

## ドメイン構成

```
domains/
├── auth/          ユーザー認証・認可
│   └── User, UserRole
├── store/         店舗管理
│   └── Store, BusinessHours, StoreHoliday, StoreMedia
├── staff/         スタッフ管理
│   └── StaffProfile, StaffSchedule, StaffBlock
├── customer/      顧客管理
│   └── Customer, CustomerStatus, CustomerNote
├── booking/       予約管理
│   └── Reservation, ReservationSlot, WaitList, Reminder
├── service/       サービスメニュー管理
│   └── ServiceMenu, ServiceType, ServiceRecord
├── subscription/  サブスクリプション管理
│   └── Plan, Subscription, Ticket, TicketUsage
├── payment/       決済管理
│   └── Payment, Refund, Invoice, Royalty, RevenueShare
├── pl/            PL・KPI管理
│   └── MonthlyPL, ExpenseItem, SalesTarget, KPI
└── notification/  通知管理
    └── Notification, Announcement
```

## ドメイン間の関係

```mermaid
flowchart LR
    Auth[認証] --> Store[店舗]
    Auth --> Customer[顧客]
    Store --> Staff[スタッフ]
    Store --> Service[サービス]
    Customer --> Booking[予約]
    Staff --> Booking
    Service --> Booking
    Customer --> Subscription[サブスクリプション]
    Booking --> Payment[決済]
    Subscription --> Payment
    Store --> PL[PL・KPI]
    Payment --> PL
    Booking --> Notification[通知]
```
