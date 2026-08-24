<template>
    <div class="app-container">
        <!-- Toast Container for Notifications -->
        <div class="toast-container" v-if="toastMessage">
            <div :class="['toast', toastType]">
                <span class="toast-icon">
                    <svg v-if="toastType === 'success'" width="20" height="20" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd" />
                    </svg>
                    <svg v-else width="20" height="20" viewBox="0 0 20 20" fill="currentColor">
                        <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zM8.707 7.293a1 1 0 00-1.414 1.414L8.586 10l-1.293 1.293a1 1 0 101.414 1.414L10 11.414l1.293 1.293a1 1 0 001.414-1.414L11.414 10l1.293-1.293a1 1 0 00-1.414-1.414L10 8.586 8.707 7.293z" clip-rule="evenodd" />
                    </svg>
                </span>
                <span>{{ toastMessage }}</span>
            </div>
        </div>

        <!-- Mobile Topbar Navigation Bar (Visible on mobile/tablet screens) -->
        <header class="mobile-topbar">
            <div class="mobile-left">
                <button @click="toggleMobileDrawer" class="mobile-menu-btn" title="Toggle Navigation Menu">
                    <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="3" y1="12" x2="21" y2="12"></line>
                        <line x1="3" y1="6" x2="21" y2="6"></line>
                        <line x1="3" y1="18" x2="21" y2="18"></line>
                    </svg>
                </button>
                <div class="mobile-brand">
                    <div class="sidebar-logo-glow"></div>
                    <span class="mobile-title">NSM MARKETING</span>
                </div>
            </div>

            <div class="mobile-right" v-if="user">
                <div class="mobile-user-avatar" :title="user.name">
                    {{ userInitials }}
                </div>
                <button @click="logout" class="mobile-logout-btn" title="Logout Account">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                        <polyline points="16 17 21 12 16 7"></polyline>
                        <line x1="21" y1="12" x2="9" y2="12"></line>
                    </svg>
                </button>
            </div>
        </header>

        <!-- Mobile Drawer Overlay Backdrop -->
        <div 
            v-if="isMobileDrawerOpen" 
            class="sidebar-overlay" 
            @click="closeMobileDrawer"
        ></div>

        <!-- Sidebar Panel -->
        <aside :class="['sidebar', { collapsed: isSidebarCollapsed, 'mobile-open': isMobileDrawerOpen }]">
            <div class="sidebar-header">
                <div class="sidebar-brand">
                    <div class="sidebar-logo-glow"></div>
                    <h1 v-if="!isSidebarCollapsed" class="sidebar-title">NSM MARKETING</h1>
                </div>
                <!-- Toggle icon next to NSM MARKETING -->
                <button 
                    @click="toggleSidebar" 
                    class="sidebar-toggle-btn" 
                    :title="isSidebarCollapsed ? 'Expand Sidebar' : 'Collapse Sidebar'"
                >
                    <svg v-if="!isSidebarCollapsed" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="15 18 9 12 15 6"></polyline>
                    </svg>
                    <svg v-else width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="9 18 15 12 9 6"></polyline>
                    </svg>
                </button>
            </div>

            <nav class="sidebar-menu">
                <Link href="/dashboard" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/dashboard' }]" title="Dashboard">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="9"></rect><rect x="14" y="3" width="7" height="5"></rect><rect x="14" y="12" width="7" height="9"></rect><rect x="3" y="16" width="7" height="5"></rect></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Dashboard</span>
                </Link>

                <Link href="/reports" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url.startsWith('/reports') && $page.url !== '/reports/create' }]" title="Daily Reports">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Daily Reports</span>
                </Link>

                <Link href="/reports/create" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/reports/create' }]" title="Submit Report">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"></path><path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Submit Report</span>
                </Link>

                <Link href="/marketing-plans" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/marketing-plans' }]" title="Daily Marketing Plan">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"></polygon></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Daily Marketing Plan</span>
                </Link>

                <Link href="/marketing-plan-report" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url.startsWith('/marketing-plan-report') }]" title="Marketing Plan Report">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="18" y1="20" x2="18" y2="10"></line><line x1="12" y1="20" x2="12" y2="4"></line><line x1="6" y1="20" x2="6" y2="14"></line></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Marketing Plan Report</span>
                </Link>

                <Link href="/follow-ups" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url.startsWith('/follow-ups') }]" title="Follow Up">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.38 8.38 0 0 1-.9 3.8 8.5 8.5 0 0 1-7.6 4.7 8.38 8.38 0 0 1-3.8-.9L3 21l1.9-5.7a8.38 8.38 0 0 1-.9-3.8 8.5 8.5 0 0 1 4.7-7.6 8.38 8.38 0 0 1 3.8-.9h.5a8.48 8.48 0 0 1 8 8v.5z"></path></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Follow Up</span>
                </Link>

                <Link href="/customer-reports" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url.startsWith('/customer-reports') }]" title="Customer Reports">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Customer Reports</span>
                </Link>

                <Link href="/monthly-payments" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url.startsWith('/monthly-payments') }]" title="Monthly Payments">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="1" x2="12" y2="23"></line><path d="M17 5H9.5a3.5 3.5 0 0 0 0 7h5a3.5 3.5 0 0 1 0 7H6"></path></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Monthly Payments</span>
                </Link>

                <Link href="/profile" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/profile' }]" title="My Profile">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">My Profile</span>
                </Link>

                <Link v-if="permissions.manage_categories" href="/categories" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/categories' }]" title="Project Categories">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 19a2 2 0 0 1-2 2H4a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h5l2 3h9a2 2 0 0 1 2 2z"></path></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Project Categories</span>
                </Link>

                <Link href="/ready-products" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url.startsWith('/ready-products') }]" title="Ready Products">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 16V8a2 2 0 0 0-1-1.73l-7-4a2 2 0 0 0-2 0l-7 4A2 2 0 0 0 3 8v8a2 2 0 0 0 1 1.73l7 4a2 2 0 0 0 2 0l7-4A2 2 0 0 0 21 16z"></path><polyline points="3.27 6.96 12 12.01 20.73 6.96"></polyline><line x1="12" y1="22.08" x2="12" y2="12"></line></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Ready Products</span>
                </Link>

                <Link v-if="permissions.manage_categories" href="/locations" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/locations' }]" title="Manage Locations">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"></path><circle cx="12" cy="10" r="3"></circle></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">Manage Locations</span>
                </Link>

                <Link v-if="permissions.manage_users" href="/users" @click="closeMobileDrawer" :class="['menu-item', { active: $page.url === '/users' }]" title="User Accounts">
                    <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                    <span v-if="!isSidebarCollapsed" class="menu-label">User Accounts</span>
                </Link>

                <div class="sidebar-footer-nav" v-if="user">
                    <div class="user-profile-widget" :title="`${user.name} (${primaryRoleName})`">
                        <div class="user-avatar">
                            {{ userInitials }}
                        </div>
                        <div v-if="!isSidebarCollapsed" class="user-details">
                            <span class="user-name">{{ user.name }}</span>
                            <span class="user-role-badge">{{ primaryRoleName }}</span>
                        </div>
                    </div>

                    <button @click="logout" class="logout-btn" :title="'Logout ' + user.name">
                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"></path>
                            <polyline points="16 17 21 12 16 7"></polyline>
                            <line x1="21" y1="12" x2="9" y2="12"></line>
                        </svg>
                        <span v-if="!isSidebarCollapsed">Logout</span>
                    </button>
                </div>
            </nav>
        </aside>

        <!-- Main Content Area -->
        <main :class="['main-content', { collapsed: isSidebarCollapsed }]">
            <header class="page-header">
                <div>
                    <h2 class="page-title-text">{{ title }}</h2>
                    <p class="page-subtitle" v-if="subtitle">{{ subtitle }}</p>
                </div>
                <div>
                    <slot name="header-actions" />
                </div>
            </header>

            <slot />
        </main>
    </div>
</template>

<script setup>
import { computed, ref, watch, onMounted } from 'vue';
import { Link, router, usePage } from '@inertiajs/vue3';

const props = defineProps({
    title: {
        type: String,
        required: true
    },
    subtitle: {
        type: String,
        default: ''
    }
});

const page = usePage();

// Auth computed values
const user = computed(() => page.props.auth.user);
const permissions = computed(() => user.value?.permissions || {});

const userInitials = computed(() => {
    if (!user.value?.name) return 'U';
    return user.value.name
        .split(' ')
        .map(n => n[0])
        .slice(0, 2)
        .join('')
        .toUpperCase();
});

const primaryRoleName = computed(() => {
    if (!user.value?.roles || user.value.roles.length === 0) return 'Guest';
    const roleMap = {
        'admin': 'Admin',
        'manager': 'Manager',
        'marketing': 'Marketing Officer'
    };
    return roleMap[user.value.roles[0]] || user.value.roles[0];
});

// Sidebar collapse & mobile drawer states
const isSidebarCollapsed = ref(false);
const isMobileDrawerOpen = ref(false);

onMounted(() => {
    const saved = localStorage.getItem('sidebar_collapsed');
    if (saved !== null) {
        isSidebarCollapsed.value = saved === 'true';
    }
});

const toggleSidebar = () => {
    isSidebarCollapsed.value = !isSidebarCollapsed.value;
    localStorage.setItem('sidebar_collapsed', isSidebarCollapsed.value);
};

const toggleMobileDrawer = () => {
    isMobileDrawerOpen.value = !isMobileDrawerOpen.value;
};

const closeMobileDrawer = () => {
    isMobileDrawerOpen.value = false;
};

// Toast system
const toastMessage = ref('');
const toastType = ref('success');

const triggerToast = (message, type = 'success') => {
    toastMessage.value = message;
    toastType.value = type;
    setTimeout(() => {
        toastMessage.value = '';
    }, 4000);
};

// Check for flash messages in the page session
watch(() => page.props.flash, (flash) => {
    if (flash?.success) {
        triggerToast(flash.success, 'success');
    } else if (flash?.error) {
        triggerToast(flash.error, 'error');
    }
}, { deep: true, immediate: true });

const logout = () => {
    router.post('/logout');
};
</script>
