<template>
    <AppLayout title="Location Management" subtitle="Manage Bangladesh Districts, Thanas, and Areas">
        <div class="locations-grid">
            
            <!-- Column 1: Districts -->
            <div class="panel">
                <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                    <h3 class="panel-title">
                        1. Districts 
                        <span class="count-badge">({{ initialDistricts.length }})</span>
                    </h3>
                </div>

                <!-- Add District Form -->
                <form @submit.prevent="submitDistrict" style="margin-bottom: 24px;">
                    <div style="display: flex; gap: 8px;">
                        <input 
                            type="text" 
                            v-model="districtForm.name" 
                            class="form-input" 
                            placeholder="Add District name..." 
                            required
                        />
                        <button type="submit" class="btn btn-primary" :disabled="districtForm.processing" style="padding: 10px 16px;">
                            Add
                        </button>
                    </div>
                    <div v-if="districtForm.errors.name" class="text-error" style="font-size: 0.75rem; margin-top: 4px;">
                        {{ districtForm.errors.name }}
                    </div>
                </form>

                <!-- Districts List -->
                <div style="max-height: 450px; overflow-y: auto; display: flex; flex-direction: column; gap: 8px; padding-right: 4px;">
                    <div 
                        v-for="dist in initialDistricts" 
                        :key="dist.id" 
                        :class="['location-item', { active: selectedDistrictId === dist.id }]"
                        @click="selectDistrict(dist.id)"
                    >
                        <div style="display: flex; align-items: center; gap: 10px; flex: 1; min-width: 0;">
                            <span v-if="editingDistrictId !== dist.id" style="font-weight: 600; text-overflow: ellipsis; overflow: hidden; white-space: nowrap;">
                                📍 {{ dist.name }}
                            </span>
                            <input 
                                v-else 
                                type="text" 
                                v-model="editDistrictForm.name" 
                                @click.stop
                                @keyup.enter="updateDistrict(dist.id)"
                                class="form-input" 
                                style="padding: 4px 8px; font-size: 0.85rem;"
                            />
                        </div>

                        <!-- Actions -->
                        <div style="display: flex; gap: 6px; flex-shrink: 0;" @click.stop>
                            <button 
                                v-if="editingDistrictId !== dist.id"
                                @click="startEditDistrict(dist)"
                                class="btn btn-secondary" 
                                style="padding: 4px 8px; font-size: 0.75rem;"
                            >
                                Edit
                            </button>
                            <button 
                                v-else
                                @click="updateDistrict(dist.id)"
                                class="btn btn-primary" 
                                style="padding: 4px 8px; font-size: 0.75rem;"
                            >
                                Save
                            </button>
                            <button 
                                @click="deleteDistrict(dist.id)"
                                class="btn btn-secondary" 
                                style="padding: 4px 8px; font-size: 0.75rem; color: var(--color-red); border-color: rgba(244,63,94,0.15);"
                            >
                                Del
                            </button>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Column 2: Thanas -->
            <div class="panel">
                <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                    <h3 class="panel-title">
                        2. Thanas / Upazilas
                        <span v-if="selectedDistrictId && !loadingThanas" class="count-badge">({{ thanas.length }})</span>
                    </h3>
                </div>

                <div v-if="selectedDistrictId">
                    <!-- Add Thana Form -->
                    <form @submit.prevent="submitThana" style="margin-bottom: 24px;">
                        <div style="display: flex; gap: 8px;">
                            <input 
                                type="text" 
                                v-model="thanaForm.name" 
                                class="form-input" 
                                placeholder="Add Thana name..." 
                                required
                            />
                            <button type="submit" class="btn btn-primary" :disabled="thanaForm.processing" style="padding: 10px 16px;">
                                Add
                            </button>
                        </div>
                        <div v-if="thanaForm.errors.name" class="text-error" style="font-size: 0.75rem; margin-top: 4px;">
                            {{ thanaForm.errors.name }}
                        </div>
                    </form>

                    <!-- Loading Spinner -->
                    <div v-if="loadingThanas" style="text-align: center; padding: 30px; color: var(--color-indigo, #6366f1); font-size: 0.9rem; font-weight: 600;">
                        ⏳ Loading Thanas...
                    </div>

                    <!-- Thana List -->
                    <div v-else-if="thanas.length > 0" style="max-height: 450px; overflow-y: auto; display: flex; flex-direction: column; gap: 8px; padding-right: 4px;">
                        <div 
                            v-for="th in thanas" 
                            :key="th.id" 
                            :class="['location-item', { active: selectedThanaId === th.id }]"
                            @click="selectThana(th.id)"
                        >
                            <div style="display: flex; align-items: center; gap: 10px; flex: 1; min-width: 0;">
                                <span v-if="editingThanaId !== th.id" style="font-weight: 600; text-overflow: ellipsis; overflow: hidden; white-space: nowrap;">
                                    🏢 {{ th.name }}
                                </span>
                                <input 
                                    v-else 
                                    type="text" 
                                    v-model="editThanaForm.name" 
                                    @click.stop
                                    @keyup.enter="updateThana(th.id)"
                                    class="form-input" 
                                    style="padding: 4px 8px; font-size: 0.85rem;"
                                />
                            </div>

                            <!-- Actions -->
                            <div style="display: flex; gap: 6px; flex-shrink: 0;" @click.stop>
                                <button 
                                    v-if="editingThanaId !== th.id"
                                    @click="startEditThana(th)"
                                    class="btn btn-secondary" 
                                    style="padding: 4px 8px; font-size: 0.75rem;"
                                >
                                    Edit
                                </button>
                                <button 
                                    v-else
                                    @click="updateThana(th.id)"
                                    class="btn btn-primary" 
                                    style="padding: 4px 8px; font-size: 0.75rem;"
                                >
                                    Save
                                </button>
                                <button 
                                    @click="deleteThana(th.id)"
                                    class="btn btn-secondary" 
                                    style="padding: 4px 8px; font-size: 0.75rem; color: var(--color-red); border-color: rgba(244,63,94,0.15);"
                                >
                                    Del
                                </button>
                            </div>
                        </div>
                    </div>
                    
                    <div v-else style="text-align: center; padding: 30px; color: var(--text-secondary); font-size: 0.88rem;">
                        No thanas found. Add one above!
                    </div>
                </div>

                <div v-else style="text-align: center; padding: 40px; color: var(--text-muted); font-size: 0.9rem;">
                    Please select a District first to load and manage Thanas.
                </div>
            </div>

            <!-- Column 3: Areas -->
            <div class="panel">
                <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                    <h3 class="panel-title">
                        3. Areas
                        <span v-if="selectedThanaId && !loadingAreas" class="count-badge">({{ areas.length }})</span>
                    </h3>
                </div>

                <div v-if="selectedThanaId">
                    <!-- Add Area Form -->
                    <form @submit.prevent="submitArea" style="margin-bottom: 24px;">
                        <div style="display: flex; gap: 8px;">
                            <input 
                                type="text" 
                                v-model="areaForm.name" 
                                class="form-input" 
                                placeholder="Add Area name..." 
                                required
                            />
                            <button type="submit" class="btn btn-primary" :disabled="areaForm.processing" style="padding: 10px 16px;">
                                Add
                            </button>
                        </div>
                        <div v-if="areaForm.errors.name" class="text-error" style="font-size: 0.75rem; margin-top: 4px;">
                            {{ areaForm.errors.name }}
                        </div>
                    </form>

                    <!-- Loading Spinner -->
                    <div v-if="loadingAreas" style="text-align: center; padding: 30px; color: var(--color-indigo, #6366f1); font-size: 0.9rem; font-weight: 600;">
                        ⏳ Loading Areas...
                    </div>

                    <!-- Areas List -->
                    <div v-else-if="areas.length > 0" style="max-height: 450px; overflow-y: auto; display: flex; flex-direction: column; gap: 8px; padding-right: 4px;">
                        <div 
                            v-for="ar in areas" 
                            :key="ar.id" 
                            class="location-item"
                        >
                            <div style="display: flex; align-items: center; gap: 10px; flex: 1; min-width: 0;">
                                <span v-if="editingAreaId !== ar.id" style="font-weight: 600; text-overflow: ellipsis; overflow: hidden; white-space: nowrap;">
                                    📌 {{ ar.name }}
                                </span>
                                <input 
                                    v-else 
                                    type="text" 
                                    v-model="editAreaForm.name" 
                                    @click.stop
                                    @keyup.enter="updateArea(ar.id)"
                                    class="form-input" 
                                    style="padding: 4px 8px; font-size: 0.85rem;"
                                />
                            </div>

                            <!-- Actions -->
                            <div style="display: flex; gap: 6px; flex-shrink: 0;">
                                <button 
                                    v-if="editingAreaId !== ar.id"
                                    @click="startEditArea(ar)"
                                    class="btn btn-secondary" 
                                    style="padding: 4px 8px; font-size: 0.75rem;"
                                >
                                    Edit
                                </button>
                                <button 
                                    v-else
                                    @click="updateArea(ar.id)"
                                    class="btn btn-primary" 
                                    style="padding: 4px 8px; font-size: 0.75rem;"
                                >
                                    Save
                                </button>
                                <button 
                                    @click="deleteArea(ar.id)"
                                    class="btn btn-secondary" 
                                    style="padding: 4px 8px; font-size: 0.75rem; color: var(--color-red); border-color: rgba(244,63,94,0.15);"
                                >
                                    Del
                                </button>
                            </div>
                        </div>
                    </div>
                    
                    <div v-else style="text-align: center; padding: 30px; color: var(--text-secondary); font-size: 0.88rem;">
                        No areas found. Add one above!
                    </div>
                </div>

                <div v-else style="text-align: center; padding: 40px; color: var(--text-muted); font-size: 0.9rem;">
                    Please select a Thana first to load and manage Areas.
                </div>
            </div>
            
        </div>
    </AppLayout>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useForm } from '@inertiajs/vue3';
import axios from 'axios';
import AppLayout from '../Layouts/AppLayout.vue';

const props = defineProps({
    initialDistricts: {
        type: Array,
        required: true
    }
});

// Selection IDs
const selectedDistrictId = ref(null);
const selectedThanaId = ref(null);

// Loading indicators
const loadingThanas = ref(false);
const loadingAreas = ref(false);

// Local arrays for dynamic loaders
const thanas = ref([]);
const areas = ref([]);

// Editing states
const editingDistrictId = ref(null);
const editingThanaId = ref(null);
const editingAreaId = ref(null);

// District Forms
const districtForm = useForm({ name: '' });
const editDistrictForm = useForm({ name: '' });

// Thana Forms
const thanaForm = useForm({ district_id: '', name: '' });
const editThanaForm = useForm({ district_id: '', name: '' });

// Area Forms
const areaForm = useForm({ thana_id: '', name: '' });
const editAreaForm = useForm({ thana_id: '', name: '' });

// Loaders
const fetchThanas = async () => {
    if (!selectedDistrictId.value) return;
    loadingThanas.value = true;
    try {
        const response = await axios.get(`/api/districts/${selectedDistrictId.value}/thanas`);
        thanas.value = response.data;
        if (thanas.value.length > 0) {
            await selectThana(thanas.value[0].id);
        } else {
            selectedThanaId.value = null;
            areas.value = [];
        }
    } catch (e) {
        console.error('Error fetching thanas:', e);
    } finally {
        loadingThanas.value = false;
    }
};

const fetchAreas = async () => {
    if (!selectedThanaId.value) return;
    loadingAreas.value = true;
    try {
        const response = await axios.get(`/api/thanas/${selectedThanaId.value}/areas`);
        areas.value = response.data;
    } catch (e) {
        console.error('Error fetching areas:', e);
    } finally {
        loadingAreas.value = false;
    }
};

// Selection clicks
const selectDistrict = async (id) => {
    selectedDistrictId.value = id;
    selectedThanaId.value = null;
    thanas.value = [];
    areas.value = [];
    editingDistrictId.value = null;
    editingThanaId.value = null;
    editingAreaId.value = null;
    await fetchThanas();
};

const selectThana = async (id) => {
    selectedThanaId.value = id;
    areas.value = [];
    editingThanaId.value = null;
    editingAreaId.value = null;
    await fetchAreas();
};

onMounted(async () => {
    if (props.initialDistricts && props.initialDistricts.length > 0) {
        await selectDistrict(props.initialDistricts[0].id);
    }
});

// --- DISTRICT SUBMISSIONS ---
const submitDistrict = () => {
    districtForm.post('/locations/districts', {
        preserveState: true,
        onSuccess: () => {
            districtForm.reset();
        }
    });
};

const startEditDistrict = (dist) => {
    editingDistrictId.value = dist.id;
    editDistrictForm.name = dist.name;
};

const updateDistrict = (id) => {
    editDistrictForm.put(`/locations/districts/${id}`, {
        preserveState: true,
        onSuccess: () => {
            editingDistrictId.value = null;
        }
    });
};

const deleteDistrict = (id) => {
    if (confirm('Are you sure you want to delete this district? This will cascade delete all thanas and areas associated with it!')) {
        districtForm.delete(`/locations/districts/${id}`, {
            preserveState: true,
            onSuccess: () => {
                if (selectedDistrictId.value === id) {
                    selectedDistrictId.value = null;
                    selectedThanaId.value = null;
                    thanas.value = [];
                    areas.value = [];
                }
            }
        });
    }
};

// --- THANA SUBMISSIONS ---
const submitThana = () => {
    thanaForm.district_id = selectedDistrictId.value;
    thanaForm.post('/locations/thanas', {
        preserveState: true,
        onSuccess: () => {
            thanaForm.reset('name');
            fetchThanas();
        }
    });
};

const startEditThana = (thana) => {
    editingThanaId.value = thana.id;
    editThanaForm.district_id = selectedDistrictId.value;
    editThanaForm.name = thana.name;
};

const updateThana = (id) => {
    editThanaForm.put(`/locations/thanas/${id}`, {
        preserveState: true,
        onSuccess: () => {
            editingThanaId.value = null;
            fetchThanas();
        }
    });
};

const deleteThana = (id) => {
    if (confirm('Are you sure you want to delete this Thana? All its areas will be deleted!')) {
        thanaForm.delete(`/locations/thanas/${id}`, {
            preserveState: true,
            onSuccess: () => {
                if (selectedThanaId.value === id) {
                    selectedThanaId.value = null;
                    areas.value = [];
                }
                fetchThanas();
            }
        });
    }
};

// --- AREA SUBMISSIONS ---
const submitArea = () => {
    areaForm.thana_id = selectedThanaId.value;
    areaForm.post('/locations/areas', {
        preserveState: true,
        onSuccess: () => {
            areaForm.reset('name');
            fetchAreas();
        }
    });
};

const startEditArea = (area) => {
    editingAreaId.value = area.id;
    editAreaForm.thana_id = selectedThanaId.value;
    editAreaForm.name = area.name;
};

const updateArea = (id) => {
    editAreaForm.put(`/locations/areas/${id}`, {
        preserveState: true,
        onSuccess: () => {
            editingAreaId.value = null;
            fetchAreas();
        }
    });
};

const deleteArea = (id) => {
    if (confirm('Are you sure you want to delete this Area?')) {
        areaForm.delete(`/locations/areas/${id}`, {
            preserveState: true,
            onSuccess: () => {
                fetchAreas();
            }
        });
    }
};
</script>

<style scoped>
.locations-grid {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 24px;
    align-items: start;
}

.count-badge {
    font-size: 0.8rem;
    color: var(--color-indigo, #818cf8);
    font-weight: bold;
    margin-left: 4px;
}

.location-item {
    display: flex;
    justify-content: space-between;
    align-items: center;
    cursor: pointer;
    padding: 12px 14px;
    border-radius: var(--radius-sm, 8px);
    background: rgba(15, 23, 42, 0.4);
    border: 1px solid var(--border-color, #334155);
    transition: all 0.2s ease;
}

.location-item:hover {
    background: rgba(255, 255, 255, 0.06);
    border-color: rgba(255, 255, 255, 0.2);
}

.location-item.active {
    background: rgba(99, 102, 241, 0.2) !important;
    border-color: #6366f1 !important;
    box-shadow: 0 0 12px rgba(99, 102, 241, 0.3);
}

@media (max-width: 1024px) {
    .locations-grid {
        grid-template-columns: 1fr;
        gap: 20px;
    }
}
</style>
