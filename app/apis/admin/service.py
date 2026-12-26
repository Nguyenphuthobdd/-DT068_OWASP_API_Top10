from apis.admin.services.get_disk_stats_service import router as get_disk_stats_router
from fastapi import APIRouter

router = APIRouter()
router.include_router(get_disk_stats_router)
