# 2. コードベース分析

## 適用パターン

### Repository パターン

```python
class BaseRepository(Generic[T]):
    def __init__(self, session: AsyncSession, model: type[T]):
        self.session = session
        self.model = model

    async def get_by_id(self, id: UUID) -> T | None:
        return await self.session.get(self.model, id)

    async def create(self, entity: T) -> T:
        self.session.add(entity)
        await self.session.flush()
        return entity
```

### Service レイヤー

```python
class ReservationService:
    def __init__(self, repo: ReservationRepository):
        self.repo = repo

    async def create_reservation(self, dto: CreateReservationDTO) -> Reservation:
        # 空き枠チェック
        await self._validate_slot_available(dto)
        # 利用回数チェック
        await self._validate_usage_limit(dto)
        # 予約作成
        return await self.repo.create(Reservation(**dto.model_dump()))
```

### Pydantic スキーマ

```python
class ReservationCreate(BaseModel):
    model_config = ConfigDict(frozen=True)

    customer_id: UUID
    store_id: UUID
    staff_id: UUID
    menu_id: UUID
    start_at: datetime
```

## コーディング規約

- Python: Ruff でフォーマット・リント
- TypeScript: Biome でフォーマット・リント
- テスト: pytest (BE) / Vitest (FE)
- 型安全: Pydantic v2 (BE) / Zod (FE)
