<template>
    <AppLayout title="Submit Daily Report" subtitle="Create and submit daily marketing logs">
        <template #header-actions>
            <Link href="/reports" class="btn btn-secondary">
                Back to Reports
            </Link>
        </template>

        <div class="panel" style="max-width: 1100px; margin: 0 auto;">
            <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 16px; margin-bottom: 24px;">
                <h3 class="panel-title">Marketing Strategy Report</h3>
            </div>

            <form @submit.prevent="submit">
                <div class="form-row form-row-2">
                    <!-- Customer Name -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="customer_name" class="form-label">Customer Name *</label>
                        <input 
                            type="text" 
                            id="customer_name" 
                            v-model="form.customer_name" 
                            class="form-input" 
                            required 
                            placeholder="e.g. John Doe"
                        />
                        <div v-if="form.errors.customer_name" class="text-error">
                            {{ form.errors.customer_name }}
                        </div>
                    </div>

                    <!-- Customer Designation -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="customer_designation_id" class="form-label">Customer Designation *</label>
                        <div style="display: flex; gap: 8px; align-items: center;">
                            <select 
                                id="customer_designation_id" 
                                v-model="form.customer_designation_id" 
                                class="form-select" 
                                required
                                style="flex: 1;"
                            >
                                <option value="" disabled>Select Designation</option>
                                <option v-for="desg in localDesignations" :key="desg.id" :value="desg.id">
                                    {{ desg.name }}
                                </option>
                            </select>
                            <button 
                                type="button" 
                                @click="openModal('designation')" 
                                class="btn-add-inline" 
                                title="Add New Designation"
                            >
                                +
                            </button>
                        </div>
                        <div v-if="form.errors.customer_designation_id" class="text-error">
                            {{ form.errors.customer_designation_id }}
                        </div>
                    </div>
                </div>

                <div class="form-row form-row-3">
                    <!-- Phone Number -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="phone_number" class="form-label">Phone Number *</label>
                        <input 
                            type="tel" 
                            id="phone_number" 
                            v-model="form.phone_number" 
                            class="form-input" 
                            required 
                            maxlength="11"
                            @input="form.phone_number = form.phone_number.replace(/\D/g, '').slice(0, 11)"
                            placeholder="e.g. 017XXXXXXXX"
                        />
                        <div v-if="form.errors.phone_number" class="text-error">
                            {{ form.errors.phone_number }}
                        </div>
                    </div>

                    <!-- Store/Org Name -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="store_name" class="form-label">Store / Organization Name *</label>
                        <input 
                            type="text" 
                            id="store_name" 
                            v-model="form.store_or_organization_name" 
                            class="form-input" 
                            required 
                            placeholder="e.g. NSM Store, Tech Solution"
                        />
                        <div v-if="form.errors.store_or_organization_name" class="text-error">
                            {{ form.errors.store_or_organization_name }}
                        </div>
                    </div>

                    <!-- Address -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="address" class="form-label">Address *</label>
                        <input 
                            type="text" 
                            id="address" 
                            v-model="form.address" 
                            class="form-input" 
                            required 
                            placeholder="e.g. Road 4, House 12..."
                        />
                        <div v-if="form.errors.address" class="text-error">
                            {{ form.errors.address }}
                        </div>
                    </div>
                </div>

                <!-- Hierarchical Location Selectors -->
                <div class="form-row form-row-4">
                    <!-- District Selection -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="district_id" class="form-label">District *</label>
                        <div style="display: flex; gap: 8px; align-items: center;">
                            <select 
                                id="district_id" 
                                v-model="selectedDistrictId" 
                                @change="handleDistrictChange"
                                class="form-select" 
                                required
                                style="flex: 1;"
                            >
                                <option value="" disabled>Select District</option>
                                <option v-for="dist in districts" :key="dist.id" :value="dist.id">
                                    {{ dist.name }}
                                </option>
                            </select>
                            <button 
                                type="button" 
                                @click="openModal('district')" 
                                class="btn-add-inline" 
                                title="Add New District"
                            >
                                +
                            </button>
                        </div>
                    </div>

                    <!-- Thana Selection -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="thana_id" class="form-label">Thana / Upazila *</label>
                        <div style="display: flex; gap: 8px; align-items: center;">
                            <select 
                                id="thana_id" 
                                v-model="selectedThanaId" 
                                @change="handleThanaChange"
                                class="form-select" 
                                required
                                :disabled="!selectedDistrictId"
                                style="flex: 1;"
                            >
                                <option value="" disabled>Select Thana</option>
                                <option v-for="th in thanas" :key="th.id" :value="th.id">
                                    {{ th.name }}
                                </option>
                            </select>
                            <button 
                                type="button" 
                                @click="openModal('thana')" 
                                :disabled="!selectedDistrictId" 
                                class="btn-add-inline" 
                                title="Add New Thana"
                            >
                                +
                            </button>
                        </div>
                    </div>

                    <!-- Area Selection -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label class="form-label">Area Name *</label>
                        <div style="display: flex; gap: 8px; align-items: center;">
                            <div style="flex: 1; min-width: 0;">
                                <SearchableSelect 
                                    v-model="form.area_id" 
                                    :options="areas"
                                    placeholder="Select Area..."
                                    :disabled="!selectedThanaId"
                                />
                            </div>
                            <button 
                                type="button" 
                                @click="openModal('area')" 
                                :disabled="!selectedThanaId" 
                                class="btn-add-inline" 
                                title="Add New Area"
                            >
                                +
                            </button>
                        </div>
                        <div v-if="form.errors.area_id" class="text-error">
                            {{ form.errors.area_id }}
                        </div>
                    </div>

                    <!-- Ward No (Optional) -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="ward_no" class="form-label">Ward No (Optional)</label>
                        <select 
                            id="ward_no" 
                            v-model="form.ward_no" 
                            class="form-select"
                        >
                            <option value="">None</option>
                            <option v-for="ward in availableWards" :key="ward" :value="String(ward)">
                                {{ isNaN(ward) ? ward : 'Ward ' + ward }}
                            </option>
                        </select>
                        <div v-if="form.errors.ward_no" class="text-error">
                            {{ form.errors.ward_no }}
                        </div>
                    </div>
                </div>

                <div class="form-row form-row-2">
                    <!-- Project Category -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="project_category_id" class="form-label">Project Type / Category *</label>
                        <div style="display: flex; gap: 8px; align-items: center;">
                            <select 
                                id="project_category_id" 
                                v-model="form.project_category_id" 
                                class="form-select" 
                                required
                                style="flex: 1;"
                            >
                                <option value="" disabled>Select Project Category</option>
                                <option v-for="cat in localCategories" :key="cat.id" :value="cat.id">
                                    {{ cat.name }}
                                </option>
                            </select>
                            <button 
                                type="button" 
                                @click="openModal('category')" 
                                class="btn-add-inline" 
                                title="Add New Category"
                            >
                                +
                            </button>
                        </div>
                        <div v-if="form.errors.project_category_id" class="text-error">
                            {{ form.errors.project_category_id }}
                        </div>
                    </div>

                    <!-- Report Date -->
                    <div class="form-group" style="margin-bottom: 0;">
                        <label for="report_date" class="form-label">Report Date *</label>
                        <input 
                            type="date" 
                            id="report_date" 
                            v-model="form.report_date" 
                            class="form-input" 
                            required
                        />
                        <div v-if="form.errors.report_date" class="text-error">
                            {{ form.errors.report_date }}
                        </div>
                    </div>
                </div>

                <!-- Signal Status Picker -->
                <div class="form-group" style="margin-bottom: 26px;">
                    <label class="form-label">Marketing Signal Color *</label>
                    <div class="signal-picker">
                        <!-- Green Signal -->
                        <label class="signal-option green">
                            <input type="radio" value="green" v-model="form.signal" required />
                            <div class="signal-visual">
                                <div class="signal-dot"></div>
                                <span class="signal-title">Green</span>
                                <span style="font-size: 0.75rem; color: var(--text-secondary); text-align: center; margin-top: 4px;">
                                    Excellent interest or project signed
                                </span>
                            </div>
                        </label>

                        <!-- Blue Signal -->
                        <label class="signal-option blue">
                            <input type="radio" value="blue" v-model="form.signal" required />
                            <div class="signal-visual">
                                <div class="signal-dot"></div>
                                <span class="signal-title">Blue</span>
                                <span style="font-size: 0.75rem; color: var(--text-secondary); text-align: center; margin-top: 4px;">
                                    Stable connection or under review
                                </span>
                            </div>
                        </label>

                        <!-- Red Signal -->
                        <label class="signal-option red">
                            <input type="radio" value="red" v-model="form.signal" required />
                            <div class="signal-visual">
                                <div class="signal-dot"></div>
                                <span class="signal-title">Red</span>
                                <span style="font-size: 0.75rem; color: var(--text-secondary); text-align: center; margin-top: 4px;">
                                    Negative feedback or low priority
                                </span>
                            </div>
                        </label>
                    </div>
                    <div v-if="form.errors.signal" class="text-error">
                        {{ form.errors.signal }}
                    </div>
                </div>

                <!-- Notes -->
                <div class="form-group" style="margin-bottom: 26px;">
                    <label for="notes" class="form-label">Marketing Strategy Notes & Feedback (Optional)</label>
                    <textarea 
                        id="notes" 
                        v-model="form.notes" 
                        class="form-input" 
                        rows="4" 
                        placeholder="Detail the discussion, next steps, feedback points, or competitor strategy observed today..."
                    ></textarea>
                    <div v-if="form.errors.notes" class="text-error">
                        {{ form.errors.notes }}
                    </div>
                </div>

                <!-- Action buttons -->
                <div class="form-actions-footer">
                    <Link href="/reports" class="btn btn-secondary">
                        Cancel
                    </Link>
                    <button 
                        type="submit" 
                        class="btn btn-primary" 
                        :disabled="form.processing"
                    >
                        {{ form.processing ? 'Submitting Report...' : 'Submit Strategy Report' }}
                    </button>
                </div>
            </form>
        </div>

        <!-- Quick Add Location & Option Modal -->
        <div v-if="modal.show" class="modal-backdrop" @click.self="closeModal">
            <div class="modal-card">
                <div class="modal-header">
                    <h4 class="modal-title">
                        {{ modalTitle }}
                    </h4>
                    <button type="button" class="btn-close" @click="closeModal">&times;</button>
                </div>
                <form @submit.prevent="submitModal">
                    <div class="modal-body">
                        <p v-if="modal.type === 'thana'" style="margin-bottom: 12px; font-size: 0.875rem; color: var(--text-secondary);">
                            Target District: <strong style="color: var(--text-main);">{{ currentDistrictName }}</strong>
                        </p>
                        <p v-if="modal.type === 'area'" style="margin-bottom: 12px; font-size: 0.875rem; color: var(--text-secondary);">
                            Target Thana: <strong style="color: var(--text-main);">{{ currentThanaName }}</strong>
                        </p>

                        <div class="form-group" style="margin-bottom: 0;">
                            <label class="form-label">
                                {{ modalLabel }}
                            </label>
                            <input 
                                type="text" 
                                v-model="modal.name" 
                                class="form-input" 
                                required 
                                :placeholder="modalPlaceholder"
                                autofocus
                            />
                            <div v-if="modal.error" class="text-error" style="margin-top: 6px;">
                                {{ modal.error }}
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" @click="closeModal">Cancel</button>
                        <button type="submit" class="btn btn-primary" :disabled="modal.saving">
                            {{ modal.saving ? 'Saving...' : 'Save & Select' }}
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { onMounted, ref, computed, watch } from 'vue';
import { Link, useForm } from '@inertiajs/vue3';
import axios from 'axios';
import AppLayout from '../Layouts/AppLayout.vue';
import SearchableSelect from '../Components/SearchableSelect.vue';

const props = defineProps({
    categories: {
        type: Array,
        required: true
    },
    designations: {
        type: Array,
        required: true
    }
});

const localCategories = ref([...props.categories]);
const localDesignations = ref([...props.designations]);

const form = useForm({
    customer_name: '',
    phone_number: '',
    area_id: '',
    store_or_organization_name: '',
    address: '',
    ward_no: '',
    customer_designation_id: '',
    project_category_id: '',
    signal: 'blue',
    report_date: '',
    notes: ''
});

// Location references
const selectedDistrictId = ref('');
const selectedThanaId = ref('');

const districts = ref([]);
const thanas = ref([]);
const areas = ref([]);

// Modal state
const modal = ref({
    show: false,
    type: '', // 'district', 'thana', 'area', 'designation', or 'category'
    name: '',
    error: '',
    saving: false
});

const currentDistrictName = computed(() => {
    const d = districts.value.find(item => item.id === selectedDistrictId.value);
    return d ? d.name : '';
});

const currentThanaName = computed(() => {
    const t = thanas.value.find(item => item.id === selectedThanaId.value);
    return t ? t.name : '';
});

const modalTitle = computed(() => {
    if (modal.value.type === 'district') return 'Add New District';
    if (modal.value.type === 'thana') return `Add New Thana / Upazila`;
    if (modal.value.type === 'area') return `Add New Area`;
    if (modal.value.type === 'designation') return 'Add New Customer Designation';
    if (modal.value.type === 'category') return 'Add New Project Category';
    return 'Add New Item';
});

const modalLabel = computed(() => {
    if (modal.value.type === 'district') return 'District Name *';
    if (modal.value.type === 'thana') return 'Thana / Upazila Name *';
    if (modal.value.type === 'area') return 'Area Name *';
    if (modal.value.type === 'designation') return 'Customer Designation Name *';
    if (modal.value.type === 'category') return 'Project Category Name *';
    return 'Name *';
});

const modalPlaceholder = computed(() => {
    if (modal.value.type === 'district') return 'Enter district name...';
    if (modal.value.type === 'thana') return 'Enter thana name...';
    if (modal.value.type === 'area') return 'Enter area name...';
    if (modal.value.type === 'designation') return 'Enter designation name (e.g. Owner, Director)...';
    if (modal.value.type === 'category') return 'Enter project category name (e.g. Construction)...';
    return 'Enter name...';
});

const openModal = (type) => {
    modal.value.type = type;
    modal.value.name = '';
    modal.value.error = '';
    modal.value.saving = false;
    modal.value.show = true;
};

const closeModal = () => {
    modal.value.show = false;
};

const submitModal = async () => {
    if (!modal.value.name.trim()) return;
    modal.value.saving = true;
    modal.value.error = '';

    try {
        if (modal.value.type === 'district') {
            const res = await axios.post('/api/districts', { name: modal.value.name.trim() });
            const newDist = res.data.district;
            districts.value.push(newDist);
            districts.value.sort((a, b) => a.name.localeCompare(b.name));
            selectedDistrictId.value = newDist.id;
            await handleDistrictChange();
        } else if (modal.value.type === 'thana') {
            const res = await axios.post('/api/thanas', {
                district_id: selectedDistrictId.value,
                name: modal.value.name.trim()
            });
            const newThana = res.data.thana;
            thanas.value.push(newThana);
            thanas.value.sort((a, b) => a.name.localeCompare(b.name));
            selectedThanaId.value = newThana.id;
            await handleThanaChange();
        } else if (modal.value.type === 'area') {
            const res = await axios.post('/api/areas', {
                thana_id: selectedThanaId.value,
                name: modal.value.name.trim()
            });
            const newArea = res.data.area;
            areas.value.push(newArea);
            areas.value.sort((a, b) => a.name.localeCompare(b.name));
            form.area_id = newArea.id;
        } else if (modal.value.type === 'designation') {
            const res = await axios.post('/api/customer-designations', { name: modal.value.name.trim() });
            const newDesg = res.data.designation;
            localDesignations.value.push(newDesg);
            localDesignations.value.sort((a, b) => a.name.localeCompare(b.name));
            form.customer_designation_id = newDesg.id;
        } else if (modal.value.type === 'category') {
            const res = await axios.post('/api/project-categories', { name: modal.value.name.trim() });
            const newCat = res.data.category;
            localCategories.value.push(newCat);
            localCategories.value.sort((a, b) => a.name.localeCompare(b.name));
            form.project_category_id = newCat.id;
        }

        closeModal();
    } catch (err) {
        if (err.response && err.response.data && err.response.data.message) {
            modal.value.error = err.response.data.message;
        } else {
            modal.value.error = 'Failed to create item. Please try again.';
        }
    } finally {
        modal.value.saving = false;
    }
};

// Wards mapping for Rangpur Sadar Areas
const rangpurWardsMap = {
    'hajirhat': [1, 2, 10, 11, 12],
    'haragachh': [7, 8, 9],
    'kotwali': ['Cantonment', 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28],
    'mahiganj': [29, 30, 33],
    'parshuram': [3, 4, 5, 6],
    'tajhat': [15, 28, 29, 31, 32]
};

// Computed property to filter wards based on selected Area
const availableWards = computed(() => {
    if (!form.area_id) return Array.from({ length: 33 }, (_, i) => i + 1);

    const selectedArea = areas.value.find(a => a.id === form.area_id);
    if (!selectedArea) return Array.from({ length: 33 }, (_, i) => i + 1);

    const areaName = selectedArea.name.toLowerCase();
    if (rangpurWardsMap[areaName]) {
        return rangpurWardsMap[areaName];
    }

    return Array.from({ length: 33 }, (_, i) => i + 1);
});

// Watch area_id to reset ward_no if it is no longer valid
watch(() => form.area_id, () => {
    if (form.ward_no) {
        const parsedWard = isNaN(form.ward_no) ? form.ward_no : Number(form.ward_no);
        if (!availableWards.value.includes(parsedWard)) {
            form.ward_no = '';
        }
    }
});

// Fetch Districts on mount
onMounted(async () => {
    // Set default report date to today
    const today = new Date();
    const offset = today.getTimezoneOffset();
    const localDate = new Date(today.getTime() - (offset * 60 * 1000));
    form.report_date = localDate.toISOString().split('T')[0];

    try {
        const response = await axios.get('/api/districts');
        districts.value = response.data;
    } catch (e) {
        console.error('Error fetching districts:', e);
    }
});

// Handle District change
const handleDistrictChange = async () => {
    selectedThanaId.value = '';
    form.area_id = '';
    thanas.value = [];
    areas.value = [];

    if (!selectedDistrictId.value) return;

    try {
        const response = await axios.get(`/api/districts/${selectedDistrictId.value}/thanas`);
        thanas.value = response.data;
    } catch (e) {
        console.error('Error fetching thanas:', e);
    }
};

// Handle Thana change
const handleThanaChange = async () => {
    form.area_id = '';
    areas.value = [];

    if (!selectedThanaId.value) return;

    try {
        const response = await axios.get(`/api/thanas/${selectedThanaId.value}/areas`);
        areas.value = response.data;
    } catch (e) {
        console.error('Error fetching areas:', e);
    }
};

const submit = () => {
    form.post('/reports');
};
</script>

<style scoped>
.form-row {
    display: grid;
    gap: 20px;
    margin-bottom: 20px;
}
.form-row-2 {
    grid-template-columns: 1fr 1fr;
}
.form-row-3 {
    grid-template-columns: 1fr 1fr 1.5fr;
}
.form-row-4 {
    grid-template-columns: 1fr 1fr 1fr 1fr;
}

.signal-picker {
    display: flex;
    gap: 16px;
    margin-top: 8px;
}

.form-actions-footer {
    display: flex;
    justify-content: flex-end;
    gap: 16px;
    border-top: 1px solid var(--border-color, #334155);
    padding-top: 24px;
}

.btn-add-inline {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    width: 44px;
    height: 44px;
    min-width: 44px;
    background: var(--accent-gradient, linear-gradient(135deg, #6366f1 0%, #4f46e5 100%));
    color: #ffffff;
    border: none;
    border-radius: 8px;
    font-size: 22px;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.2s ease;
    box-shadow: 0 2px 6px rgba(99, 102, 241, 0.25);
    flex-shrink: 0;
}

.btn-add-inline:hover:not(:disabled) {
    transform: translateY(-1px);
    box-shadow: 0 4px 12px rgba(99, 102, 241, 0.35);
    background: linear-gradient(135deg, #4f46e5 0%, #4338ca 100%);
}

.btn-add-inline:disabled {
    opacity: 0.4;
    cursor: not-allowed;
    box-shadow: none;
}

.modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    right: 0;
    bottom: 0;
    background: rgba(15, 23, 42, 0.75);
    backdrop-filter: blur(4px);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 9999;
}

.modal-card {
    background: var(--bg-card, #1e293b);
    border: 1px solid var(--border-color, #334155);
    border-radius: 12px;
    width: 90%;
    max-width: 450px;
    box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.5);
    overflow: hidden;
}

.modal-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 16px 20px;
    border-bottom: 1px solid var(--border-color, #334155);
}

.modal-title {
    margin: 0;
    font-size: 1.1rem;
    font-weight: 600;
    color: var(--text-main, #f8fafc);
}

.btn-close {
    background: none;
    border: none;
    font-size: 24px;
    color: var(--text-secondary, #94a3b8);
    cursor: pointer;
    line-height: 1;
}

.modal-body {
    padding: 20px;
}

.modal-footer {
    display: flex;
    justify-content: flex-end;
    gap: 12px;
    padding: 16px 20px;
    border-top: 1px solid var(--border-color, #334155);
}

/* Tablet Responsiveness */
@media (max-width: 992px) {
    .form-row-3, .form-row-4 {
        grid-template-columns: 1fr 1fr;
    }
}

/* Mobile Responsiveness (< 640px) */
@media (max-width: 640px) {
    .form-row, .form-row-2, .form-row-3, .form-row-4 {
        grid-template-columns: 1fr !important;
        gap: 16px !important;
        margin-bottom: 16px !important;
    }

    .signal-picker {
        flex-direction: column;
        gap: 12px;
    }

    .form-actions-footer {
        flex-direction: column-reverse;
        gap: 12px;
        padding-top: 20px;
    }

    .form-actions-footer .btn {
        width: 100%;
        min-height: 48px;
        font-size: 1rem;
        font-weight: 700;
    }
}
</style>

