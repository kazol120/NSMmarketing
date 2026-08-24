<template>
    <div class="searchable-select-container" v-click-outside="closeDropdown" :class="{ disabled, 'is-open': isOpen }">
        <!-- Display Box -->
        <div 
            class="select-display" 
            @click="toggleDropdown" 
            :class="{ open: isOpen, disabled }"
        >
            <span v-if="selectedOptionName" class="selected-text">{{ selectedOptionName }}</span>
            <span v-else class="placeholder-text">{{ placeholder || 'Select option...' }}</span>
            
            <svg class="chevron" width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                <polyline points="6 9 12 15 18 9"></polyline>
            </svg>
        </div>

        <!-- Dropdown List -->
        <div v-if="isOpen && !disabled" class="select-dropdown">
            <!-- Search Input -->
            <div class="search-wrapper">
                <input 
                    type="text" 
                    v-model="searchQuery" 
                    placeholder="Search options..." 
                    class="search-input"
                    ref="searchInput"
                    @click.stop
                />
            </div>

            <!-- Options list -->
            <div class="options-list">
                <div 
                    v-for="opt in filteredOptions" 
                    :key="opt.id"
                    @click="selectOption(opt)"
                    :class="['option-item', { selected: opt.id === modelValue }]"
                >
                    {{ opt.name }}
                </div>
                <div v-if="filteredOptions.length === 0" class="no-options">
                    No results found
                </div>
            </div>
        </div>
    </div>
</template>

<script setup>
import { ref, computed, nextTick, watch } from 'vue';

const props = defineProps({
    modelValue: {
        type: [String, Number],
        default: ''
    },
    options: {
        type: Array,
        required: true
    },
    placeholder: {
        type: String,
        default: 'Select option...'
    },
    disabled: {
        type: Boolean,
        default: false
    }
});

const emit = defineEmits(['update:modelValue', 'change']);

const isOpen = ref(false);
const searchQuery = ref('');
const searchInput = ref(null);

const toggleDropdown = () => {
    if (props.disabled) return;
    isOpen.value = !isOpen.value;
    if (isOpen.value) {
        searchQuery.value = '';
        nextTick(() => {
            if (searchInput.value) searchInput.value.focus();
        });
    }
};

const closeDropdown = () => {
    isOpen.value = false;
};

const selectOption = (option) => {
    emit('update:modelValue', option.id);
    emit('change', option.id);
    closeDropdown();
};

const selectedOptionName = computed(() => {
    const selected = props.options.find(opt => opt.id === props.modelValue);
    return selected ? selected.name : '';
});

const filteredOptions = computed(() => {
    if (!searchQuery.value) return props.options;
    const query = searchQuery.value.toLowerCase().trim();
    return props.options.filter(opt => opt.name.toLowerCase().includes(query));
});

// Watch options changes to reset selection if selected item disappears
watch(() => props.options, (newOptions) => {
    const exists = newOptions.some(opt => opt.id === props.modelValue);
    if (!exists && props.modelValue) {
        emit('update:modelValue', '');
        emit('change', '');
    }
});

// Directive to detect click outside
const vClickOutside = {
    mounted(el, binding) {
        el.clickOutsideEvent = (event) => {
            if (!(el === event.target || el.contains(event.target))) {
                binding.value();
            }
        };
        document.body.addEventListener('click', el.clickOutsideEvent);
    },
    unmounted(el) {
        document.body.removeEventListener('click', el.clickOutsideEvent);
    }
};
</script>

<style scoped>
.searchable-select-container {
    position: relative;
    width: 100%;
    user-select: none;
    z-index: 1;
}
.searchable-select-container.is-open {
    z-index: 9999;
}
.searchable-select-container.disabled {
    cursor: not-allowed;
    opacity: 0.6;
}

.select-display {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 16px;
    background-color: var(--input-bg, #111827);
    border: 1px solid var(--border-color, #374151);
    border-radius: var(--radius-sm, 8px);
    color: var(--text-primary, #f9fafb);
    cursor: pointer;
    font-size: 0.95rem;
    transition: all 0.2s ease-in-out;
}
.select-display:hover:not(.disabled) {
    border-color: var(--color-indigo, #6366f1);
}
.select-display.open {
    border-color: var(--color-indigo, #6366f1);
    box-shadow: 0 0 0 2px rgba(99,102,241,0.25);
}
.select-display.disabled {
    cursor: not-allowed;
}

.placeholder-text {
    color: var(--text-muted, #9ca3af);
}
.selected-text {
    color: var(--text-primary, #f9fafb);
    font-weight: 500;
}
.chevron {
    color: var(--text-secondary, #9ca3af);
    transition: transform 0.2s;
}
.select-display.open .chevron {
    transform: rotate(180deg);
}

.select-dropdown {
    position: absolute;
    top: calc(100% + 6px);
    left: 0;
    width: 100%;
    min-width: 100%;
    max-width: 100%;
    background-color: var(--panel-bg, #1e293b);
    border: 1px solid var(--border-color, #374151);
    border-radius: 8px;
    box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.7), 0 8px 10px -6px rgba(0, 0, 0, 0.5);
    z-index: 10000;
    max-height: 250px;
    display: flex;
    flex-direction: column;
    overflow: hidden;
}

.search-wrapper {
    padding: 10px;
    border-bottom: 1px solid var(--border-color, #374151);
    background-color: var(--panel-bg, #1e293b);
}
.search-input {
    width: 100%;
    padding: 8px 12px;
    font-size: 0.88rem;
    background-color: var(--input-bg, #111827);
    border: 1px solid var(--border-color, #374151);
    border-radius: 6px;
    color: var(--text-primary, #f9fafb);
    outline: none;
}
.search-input:focus {
    border-color: var(--color-indigo, #6366f1);
}

.options-list {
    overflow-y: auto;
    flex: 1;
    max-height: 190px;
    background-color: var(--panel-bg, #1e293b);
}

.option-item {
    padding: 10px 16px;
    font-size: 0.9rem;
    color: var(--text-secondary, #d1d5db);
    cursor: pointer;
    background-color: var(--panel-bg, #1e293b);
    transition: background-color 0.15s;
}
.option-item:hover {
    background-color: rgba(99, 102, 241, 0.15);
    color: var(--text-primary, #ffffff);
}
.option-item.selected {
    background-color: var(--color-indigo, #6366f1);
    color: #ffffff;
    font-weight: 600;
}

.no-options {
    padding: 14px;
    text-align: center;
    color: var(--text-muted, #9ca3af);
    font-size: 0.88rem;
    background-color: var(--panel-bg, #1e293b);
}
</style>
