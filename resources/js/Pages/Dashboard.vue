<template>
    <AppLayout title="Dashboard" subtitle="Marketing strategy dashboard & stats overview">
        <!-- Quick Action Header Actions Slot -->
        <template #header-actions>
            <div style="display: flex; align-items: center; gap: 12px; flex-wrap: wrap;">
                <!-- Officer Filter Dropdown -->
                <div v-if="officers && officers.length > 0" style="display: flex; align-items: center; gap: 8px;">
                    <label for="officer_filter" style="font-size: 0.82rem; font-weight: 600; color: var(--text-secondary); white-space: nowrap;">
                        Filter by Officer:
                    </label>
                    <select 
                        id="officer_filter" 
                        v-model="selectedOfficerId" 
                        @change="handleOfficerChange"
                        class="form-select"
                        style="padding: 8px 14px; font-size: 0.85rem; width: 200px; background-color: var(--panel-bg); margin-bottom: 0;"
                    >
                        <option value="">-- All Officers --</option>
                        <option v-for="off in officers" :key="off.id" :value="off.id">
                            {{ off.name }}
                        </option>
                    </select>
                </div>


            </div>
        </template>

        <!-- Stats Grid -->
        <section class="card-grid">
            <Link href="/reports?all=1" class="stat-card indigo" style="text-decoration: none; cursor: pointer;">
                <div class="stat-header">
                    <span>Total Marketing Reports</span>
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
                </div>
                <div class="stat-value">{{ stats.totalReports }}</div>
                <div class="stat-glow"></div>
            </Link>

            <Link href="/reports?signal=green" class="stat-card green" style="text-decoration: none; cursor: pointer;">
                <div class="stat-header">
                    <span>Green Signals (Excellent)</span>
                    <span class="status-signal green">Green</span>
                </div>
                <div class="stat-value">{{ stats.greenCount }}</div>
                <div class="progress-bar-container">
                    <div class="progress-bar-fill green" :style="{ width: percentGreen + '%' }"></div>
                </div>
                <div class="stat-glow"></div>
            </Link>

            <Link href="/reports?signal=blue" class="stat-card blue" style="text-decoration: none; cursor: pointer;">
                <div class="stat-header">
                    <span>Blue Signals (Stable)</span>
                    <span class="status-signal blue">Blue</span>
                </div>
                <div class="stat-value">{{ stats.blueCount }}</div>
                <div class="progress-bar-container">
                    <div class="progress-bar-fill blue" :style="{ width: percentBlue + '%' }"></div>
                </div>
                <div class="stat-glow"></div>
            </Link>

            <Link href="/reports?signal=red" class="stat-card red" style="text-decoration: none; cursor: pointer;">
                <div class="stat-header">
                    <span>Red Signals (Critical / Action Needed)</span>
                    <span class="status-signal red">Red</span>
                </div>
                <div class="stat-value">{{ stats.redCount }}</div>
                <div class="progress-bar-container">
                    <div class="progress-bar-fill red" :style="{ width: percentRed + '%' }"></div>
                </div>
                <div class="stat-glow"></div>
            </Link>
        </section>

        <!-- Month Progress Chart Panel -->
        <section class="panel" style="margin-bottom: 24px;">
            <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                <div style="display: flex; align-items: center; justify-content: space-between; width: 100%; flex-wrap: wrap; gap: 12px;">
                    <div>
                        <h3 class="panel-title" style="font-size: 1.15rem; display: flex; align-items: center; gap: 8px;">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" class="text-indigo"><path d="M18 20V10"></path><path d="M12 20V4"></path><path d="M6 20v-6"></path></svg>
                            Current Month Day-Wise Progress
                        </h3>
                        <p style="font-size: 0.8rem; color: var(--text-secondary); margin-top: 4px;">
                            Daily breakdown of marketing customer reports by response signal (Red, Blue, Green)
                        </p>
                    </div>
                    <!-- Legend -->
                    <div style="display: flex; gap: 16px; font-size: 0.8rem; font-weight: 600;">
                        <span style="display: flex; align-items: center; gap: 6px;">
                            <span style="width: 10px; height: 10px; border-radius: 2px; background-color: var(--color-green);"></span>
                            Green (Excellent)
                        </span>
                        <span style="display: flex; align-items: center; gap: 6px;">
                            <span style="width: 10px; height: 10px; border-radius: 2px; background-color: var(--color-blue); box-shadow: 0 0 8px rgba(59,130,246,0.3);"></span>
                            Blue (Stable)
                        </span>
                        <span style="display: flex; align-items: center; gap: 6px;">
                            <span style="width: 10px; height: 10px; border-radius: 2px; background-color: var(--color-red);"></span>
                            Red (Critical)
                        </span>
                    </div>
                </div>
            </div>

            <!-- Stacked Bar Chart Component (Custom CSS/Grid) -->
            <div style="display: flex; flex-direction: column; gap: 12px; padding: 10px 0;">
                <!-- Main Row containing Y-Axis and Bars -->
                <div style="display: flex; gap: 12px; align-items: end;">
                    <!-- Y Axis Labels -->
                    <div style="display: flex; flex-direction: column; justify-content: space-between; height: 260px; text-align: right; width: 35px; font-size: 0.72rem; color: var(--text-secondary); font-weight: 700; line-height: 1; padding-bottom: 4px; pointer-events: none;">
                        <span>{{ maxReportsInMonth }}</span>
                        <span>{{ Math.round(maxReportsInMonth * 0.75) }}</span>
                        <span>{{ Math.round(maxReportsInMonth * 0.5) }}</span>
                        <span>{{ Math.round(maxReportsInMonth * 0.25) }}</span>
                        <span>0</span>
                    </div>

                    <!-- Chart Area -->
                    <div style="position: relative; height: 260px; border-bottom: 2px solid var(--border-color); display: flex; align-items: end; gap: 4px; padding-bottom: 4px; flex: 1;">
                        
                        <!-- Y Axis Guide Lines (horizontal reference lines) -->
                        <div style="position: absolute; left: 0; right: 0; bottom: 0; top: 0; display: flex; flex-direction: column; justify-content: space-between; pointer-events: none; opacity: 0.05;">
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                        </div>

                        <!-- Bars -->
                        <div 
                            v-for="progress in monthProgress" 
                            :key="progress.day" 
                            style="flex: 1; display: flex; flex-direction: column; justify-content: end; height: 100%; position: relative;"
                            class="chart-bar-container"
                        >
                            <!-- Tooltip on Hover -->
                            <div class="chart-tooltip" style="position: absolute; bottom: 100%; left: 50%; transform: translateX(-50%) translateY(-10px); background: #1e293b; border: 1px solid var(--border-color); border-radius: var(--radius-sm); padding: 8px 12px; font-size: 0.78rem; pointer-events: none; z-index: 10; white-space: nowrap; box-shadow: var(--shadow-lg); display: none;">
                                <div style="font-weight: 700; border-bottom: 1px solid rgba(255,255,255,0.08); padding-bottom: 4px; margin-bottom: 4px; color: var(--text-primary);">
                                    Day {{ progress.day }}
                                </div>
                                <div style="color: var(--text-secondary); display: flex; flex-direction: column; gap: 2px;">
                                    <span>Total Customers: <strong style="color:var(--text-primary);">{{ progress.total }}</strong></span>
                                    <span style="display:flex; align-items:center; gap: 4px;"><span style="width:6px; height:6px; border-radius:50%; background:var(--color-green);"></span> Green: <strong>{{ progress.green }}</strong></span>
                                    <span style="display:flex; align-items:center; gap: 4px;"><span style="width:6px; height:6px; border-radius:50%; background:var(--color-blue);"></span> Blue: <strong>{{ progress.blue }}</strong></span>
                                    <span style="display:flex; align-items:center; gap: 4px;"><span style="width:6px; height:6px; border-radius:50%; background:var(--color-red);"></span> Red: <strong>{{ progress.red }}</strong></span>
                                </div>
                            </div>

                            <!-- The Bar Wrapper (scaled relative to max reports in month) -->
                            <div 
                                v-if="progress.total > 0"
                                :style="{ height: getBarHeight(progress.total) + '%' }" 
                                style="width: 100%; border-radius: 4px 4px 0 0; overflow: hidden; display: flex; flex-direction: column-reverse; cursor: pointer;"
                            >
                                <!-- Green Section -->
                                <div 
                                    v-if="progress.green > 0"
                                    :style="{ height: (progress.green / progress.total * 100) + '%' }" 
                                    style="background-color: var(--color-green); transition: all 0.2s;"
                                    title="Green"
                                ></div>
                                <!-- Blue Section -->
                                <div 
                                    v-if="progress.blue > 0"
                                    :style="{ height: (progress.blue / progress.total * 100) + '%' }" 
                                    style="background-color: var(--color-blue); transition: all 0.2s;"
                                    title="Blue"
                                ></div>
                                <!-- Red Section -->
                                <div 
                                    v-if="progress.red > 0"
                                    :style="{ height: (progress.red / progress.total * 100) + '%' }" 
                                    style="background-color: var(--color-red); transition: all 0.2s;"
                                    title="Red"
                                ></div>
                            </div>

                            <!-- Empty state bar height helper (so you can hover over empty days) -->
                            <div 
                                v-else 
                                style="height: 100%; width: 100%; cursor: pointer;"
                            ></div>
                        </div>
                    </div>
                </div>

                <!-- X Axis Labels (Days of Month) -->
                <div style="display: flex; gap: 4px; text-align: center; margin-left: 47px;">
                    <div 
                        v-for="progress in monthProgress" 
                        :key="progress.day" 
                        style="flex: 1; font-size: 0.68rem; font-weight: 700; color: var(--text-secondary);"
                    >
                        {{ progress.day }}
                    </div>
                </div>
            </div>
        </section>

        <!-- Yearly Progress Chart Panel -->
        <section class="panel" style="margin-bottom: 24px;">
            <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                <div style="display: flex; align-items: center; justify-content: space-between; width: 100%; flex-wrap: wrap; gap: 12px;">
                    <div>
                        <h3 class="panel-title" style="font-size: 1.15rem; display: flex; align-items: center; gap: 8px;">
                            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" class="text-indigo"><line x1="18" y1="20" x2="18" y2="10"></line><line x1="12" y1="20" x2="12" y2="4"></line><line x1="6" y1="20" x2="6" y2="14"></line></svg>
                            Current Year Month-Wise Progress
                        </h3>
                        <p style="font-size: 0.8rem; color: var(--text-secondary); margin-top: 4px;">
                            Monthly breakdown of marketing customer reports by response signal (Red, Blue, Green)
                        </p>
                    </div>
                    <!-- Legend -->
                    <div style="display: flex; gap: 16px; font-size: 0.8rem; font-weight: 600;">
                        <span style="display: flex; align-items: center; gap: 6px;">
                            <span style="width: 10px; height: 10px; border-radius: 2px; background-color: var(--color-green);"></span>
                            Green (Excellent)
                        </span>
                        <span style="display: flex; align-items: center; gap: 6px;">
                            <span style="width: 10px; height: 10px; border-radius: 2px; background-color: var(--color-blue); box-shadow: 0 0 8px rgba(59,130,246,0.3);"></span>
                            Blue (Stable)
                        </span>
                        <span style="display: flex; align-items: center; gap: 6px;">
                            <span style="width: 10px; height: 10px; border-radius: 2px; background-color: var(--color-red);"></span>
                            Red (Critical)
                        </span>
                    </div>
                </div>
            </div>

            <!-- Stacked Bar Chart Component (Custom CSS/Grid) -->
            <div style="display: flex; flex-direction: column; gap: 12px; padding: 10px 0;">
                <!-- Main Row containing Y-Axis and Bars -->
                <div style="display: flex; gap: 12px; align-items: end;">
                    <!-- Y Axis Labels -->
                    <div style="display: flex; flex-direction: column; justify-content: space-between; height: 260px; text-align: right; width: 35px; font-size: 0.72rem; color: var(--text-secondary); font-weight: 700; line-height: 1; padding-bottom: 4px; pointer-events: none;">
                        <span>{{ maxReportsInYear }}</span>
                        <span>{{ Math.round(maxReportsInYear * 0.75) }}</span>
                        <span>{{ Math.round(maxReportsInYear * 0.5) }}</span>
                        <span>{{ Math.round(maxReportsInYear * 0.25) }}</span>
                        <span>0</span>
                    </div>

                    <!-- Chart Area -->
                    <div style="position: relative; height: 260px; border-bottom: 2px solid var(--border-color); display: flex; align-items: end; gap: 12px; padding-bottom: 4px; flex: 1;">
                        
                        <!-- Y Axis Guide Lines (horizontal reference lines) -->
                        <div style="position: absolute; left: 0; right: 0; bottom: 0; top: 0; display: flex; flex-direction: column; justify-content: space-between; pointer-events: none; opacity: 0.05;">
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                        </div>

                        <!-- Bars -->
                        <div 
                            v-for="progress in yearProgress" 
                            :key="progress.month" 
                            style="flex: 1; display: flex; flex-direction: column; justify-content: end; height: 100%; position: relative;"
                            class="chart-bar-container"
                        >
                            <!-- Tooltip on Hover -->
                            <div class="chart-tooltip" style="position: absolute; bottom: 100%; left: 50%; transform: translateX(-50%) translateY(-10px); background: #1e293b; border: 1px solid var(--border-color); border-radius: var(--radius-sm); padding: 8px 12px; font-size: 0.78rem; pointer-events: none; z-index: 10; white-space: nowrap; box-shadow: var(--shadow-lg); display: none;">
                                <div style="font-weight: 700; border-bottom: 1px solid rgba(255,255,255,0.08); padding-bottom: 4px; margin-bottom: 4px; color: var(--text-primary);">
                                    {{ progress.name }}
                                </div>
                                <div style="color: var(--text-secondary); display: flex; flex-direction: column; gap: 2px;">
                                    <span>Total Customers: <strong style="color:var(--text-primary);">{{ progress.total }}</strong></span>
                                    <span style="display:flex; align-items:center; gap: 4px;"><span style="width:6px; height:6px; border-radius:50%; background:var(--color-green);"></span> Green: <strong>{{ progress.green }}</strong></span>
                                    <span style="display:flex; align-items:center; gap: 4px;"><span style="width:6px; height:6px; border-radius:50%; background:var(--color-blue);"></span> Blue: <strong>{{ progress.blue }}</strong></span>
                                    <span style="display:flex; align-items:center; gap: 4px;"><span style="width:6px; height:6px; border-radius:50%; background:var(--color-red);"></span> Red: <strong>{{ progress.red }}</strong></span>
                                </div>
                            </div>

                            <!-- The Bar Wrapper (scaled relative to max reports in year) -->
                            <div 
                                v-if="progress.total > 0"
                                :style="{ height: getYearBarHeight(progress.total) + '%' }" 
                                style="width: 100%; border-radius: 4px 4px 0 0; overflow: hidden; display: flex; flex-direction: column-reverse; cursor: pointer;"
                            >
                                <!-- Green Section -->
                                <div 
                                    v-if="progress.green > 0"
                                    :style="{ height: (progress.green / progress.total * 100) + '%' }" 
                                    style="background-color: var(--color-green); transition: all 0.2s;"
                                    title="Green"
                                ></div>
                                <!-- Blue Section -->
                                <div 
                                    v-if="progress.blue > 0"
                                    :style="{ height: (progress.blue / progress.total * 100) + '%' }" 
                                    style="background-color: var(--color-blue); transition: all 0.2s;"
                                    title="Blue"
                                ></div>
                                <!-- Red Section -->
                                <div 
                                    v-if="progress.red > 0"
                                    :style="{ height: (progress.red / progress.total * 100) + '%' }" 
                                    style="background-color: var(--color-red); transition: all 0.2s;"
                                    title="Red"
                                ></div>
                            </div>

                            <!-- Empty state bar height helper (so you can hover over empty months) -->
                            <div 
                                v-else 
                                style="height: 100%; width: 100%; cursor: pointer;"
                            ></div>
                        </div>
                    </div>
                </div>

                <!-- X Axis Labels (Months of Year) -->
                <div style="display: flex; gap: 12px; text-align: center; margin-left: 47px;">
                    <div 
                        v-for="progress in yearProgress" 
                        :key="progress.month" 
                        style="flex: 1; font-size: 0.72rem; font-weight: 700; color: var(--text-secondary);"
                    >
                        {{ progress.name }}
                    </div>
                </div>
            </div>
        </section>

        <!-- Status Changes History Chart Panel -->
        <section class="panel" style="margin-bottom: 24px;">
            <div class="panel-header" style="border-bottom: 1px solid var(--border-color); padding-bottom: 12px; margin-bottom: 20px;">
                <div>
                    <h3 class="panel-title" style="font-size: 1.15rem; display: flex; align-items: center; gap: 8px;">
                        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round" class="text-indigo"><circle cx="12" cy="12" r="10"></circle><polyline points="12 6 12 12 16 14"></polyline></svg>
                        Current Month Status Updates Trend
                    </h3>
                    <p style="font-size: 0.8rem; color: var(--text-secondary); margin-top: 4px;">
                        Daily trend of how many times report signal statuses were changed or updated
                    </p>
                </div>
            </div>

            <!-- Bar Chart Component (Custom CSS/Grid) -->
            <div style="display: flex; flex-direction: column; gap: 12px; padding: 10px 0;">
                <!-- Main Row containing Y-Axis and Bars -->
                <div style="display: flex; gap: 12px; align-items: end;">
                    <!-- Y Axis Labels -->
                    <div style="display: flex; flex-direction: column; justify-content: space-between; height: 180px; text-align: right; width: 35px; font-size: 0.72rem; color: var(--text-secondary); font-weight: 700; line-height: 1; padding-bottom: 4px; pointer-events: none;">
                        <span>{{ maxStatusChangesInMonth }}</span>
                        <span>{{ Math.round(maxStatusChangesInMonth * 0.67) }}</span>
                        <span>{{ Math.round(maxStatusChangesInMonth * 0.33) }}</span>
                        <span>0</span>
                    </div>

                    <!-- Chart Area -->
                    <div style="position: relative; height: 180px; border-bottom: 2px solid var(--border-color); display: flex; align-items: end; gap: 4px; padding-bottom: 4px; flex: 1;">
                        
                        <!-- Y Axis Guide Lines (horizontal reference lines) -->
                        <div style="position: absolute; left: 0; right: 0; bottom: 0; top: 0; display: flex; flex-direction: column; justify-content: space-between; pointer-events: none; opacity: 0.05;">
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                            <div style="border-top: 1px dashed var(--text-primary); width: 100%;"></div>
                        </div>

                        <!-- Bars -->
                        <div 
                            v-for="progress in statusChangeProgress" 
                            :key="progress.day" 
                            style="flex: 1; display: flex; flex-direction: column; justify-content: end; height: 100%; position: relative;"
                            class="chart-bar-container"
                        >
                            <!-- Tooltip on Hover -->
                            <div class="chart-tooltip" style="position: absolute; bottom: 100%; left: 50%; transform: translateX(-50%) translateY(-10px); background: #1e293b; border: 1px solid var(--border-color); border-radius: var(--radius-sm); padding: 8px 12px; font-size: 0.78rem; pointer-events: none; z-index: 10; white-space: nowrap; box-shadow: var(--shadow-lg); display: none;">
                                <div style="font-weight: 700; border-bottom: 1px solid rgba(255,255,255,0.08); padding-bottom: 4px; margin-bottom: 4px; color: var(--text-primary);">
                                    Day {{ progress.day }}
                                </div>
                                <div style="color: var(--text-secondary);">
                                    Status Changes: <strong style="color:var(--color-indigo-light, #818cf8);">{{ progress.total }} updates</strong>
                                </div>
                            </div>

                            <!-- Bar Wrapper -->
                            <div 
                                v-if="progress.total > 0"
                                :style="{ height: getStatusChangeBarHeight(progress.total) + '%' }" 
                                style="width: 100%; border-radius: 4px 4px 0 0; background-color: var(--color-accent); cursor: pointer; transition: all 0.2s;"
                            ></div>

                            <!-- Empty state bar height helper -->
                            <div 
                                v-else 
                                style="height: 100%; width: 100%; cursor: pointer;"
                            ></div>
                        </div>
                    </div>
                </div>

                <!-- X Axis Labels -->
                <div style="display: flex; gap: 4px; text-align: center; margin-left: 47px;">
                    <div 
                        v-for="progress in statusChangeProgress" 
                        :key="progress.day" 
                        style="flex: 1; font-size: 0.68rem; font-weight: 700; color: var(--text-secondary);"
                    >
                        {{ progress.day }}
                    </div>
                </div>
            </div>
        </section>



        <!-- Category Spread & Active Areas 2-Column Grid -->
        <div class="content-grid-2">
            <!-- Category Breakdown Panel -->
            <div class="panel">
                <div class="panel-header" style="margin-bottom: 16px;">
                    <h3 class="panel-title" style="font-size: 1.1rem;">Category Spread</h3>
                </div>
                <div class="category-breakdown-list" v-if="categoryBreakdown.length > 0">
                    <div v-for="cat in categoryBreakdown" :key="cat.name" style="margin-bottom: 14px;">
                        <div style="display: flex; justify-content: space-between; font-size: 0.85rem; margin-bottom: 4px;">
                            <span style="font-weight: 600;">{{ cat.name }}</span>
                            <span style="color: var(--text-secondary); font-weight: 700;">{{ cat.value }} reports</span>
                        </div>
                        <div class="progress-bar-container">
                            <div class="progress-bar-fill" style="background-color: var(--color-accent);" :style="{ width: (cat.value / stats.totalReports * 100) + '%' }"></div>
                        </div>
                    </div>
                </div>
                <div v-else style="color: var(--text-secondary); font-size: 0.9rem; text-align: center; padding: 10px 0;">
                    No category data.
                </div>
            </div>

            <!-- Active Marketing Areas Panel -->
            <div class="panel">
                <div class="panel-header" style="margin-bottom: 16px;">
                    <h3 class="panel-title" style="font-size: 1.1rem;">Active Marketing Areas</h3>
                </div>
                <div class="area-breakdown-list" v-if="areaBreakdown.length > 0">
                    <div v-for="area in areaBreakdown" :key="area.name" style="display: flex; justify-content: space-between; align-items: center; padding: 10px 14px; background-color: rgba(255,255,255,0.02); border-radius: var(--radius-sm); margin-bottom: 8px; border: 1px solid var(--border-color);">
                        <span style="font-weight: 600; font-size: 0.9rem;">{{ area.name }}</span>
                        <span class="badge badge-indigo" style="font-weight: 800;">{{ area.value }} logs</span>
                    </div>
                </div>
                <div v-else style="color: var(--text-secondary); font-size: 0.9rem; text-align: center; padding: 10px 0;">
                    No active area logs.
                </div>
            </div>
        </div>
    </AppLayout>
</template>

<script setup>
import { computed, ref, watch } from 'vue';
import { Link, router } from '@inertiajs/vue3';
import AppLayout from './Layouts/AppLayout.vue';

const props = defineProps({
    stats: {
        type: Object,
        required: true
    },
    recentReports: {
        type: Array,
        required: true
    },
    categoryBreakdown: {
        type: Array,
        required: true
    },
    areaBreakdown: {
        type: Array,
        required: true
    },
    monthProgress: {
        type: Array,
        required: true
    },
    yearProgress: {
        type: Array,
        required: true
    },
    statusChangeProgress: {
        type: Array,
        required: true
    },
    officers: {
        type: Array,
        default: () => []
    },
    selectedUserId: {
        type: Number,
        default: null
    }
});

const selectedOfficerId = ref(props.selectedUserId || '');

const handleOfficerChange = () => {
    router.get('/dashboard', { user_id: selectedOfficerId.value || null }, {
        preserveState: true,
        preserveScroll: true
    });
};

watch(() => props.selectedUserId, (newVal) => {
    selectedOfficerId.value = newVal || '';
});

const percentGreen = computed(() => {
    if (!props.stats.totalReports) return 0;
    return Math.round((props.stats.greenCount / props.stats.totalReports) * 100);
});

const percentBlue = computed(() => {
    if (!props.stats.totalReports) return 0;
    return Math.round((props.stats.blueCount / props.stats.totalReports) * 100);
});

const percentRed = computed(() => {
    if (!props.stats.totalReports) return 0;
    return Math.round((props.stats.redCount / props.stats.totalReports) * 100);
});

const maxReportsInMonth = computed(() => {
    const max = Math.max(...props.monthProgress.map(p => p.total), 0);
    // Round up to nearest multiple of 4 (minimum 4)
    return Math.max(Math.ceil(max / 4) * 4, 4);
});

const getBarHeight = (total) => {
    return Math.round((total / maxReportsInMonth.value) * 100);
};

const maxReportsInYear = computed(() => {
    const max = Math.max(...props.yearProgress.map(p => p.total), 0);
    // Round up to nearest multiple of 4 (minimum 4)
    return Math.max(Math.ceil(max / 4) * 4, 4);
});

const getYearBarHeight = (total) => {
    return Math.round((total / maxReportsInYear.value) * 100);
};

const maxStatusChangesInMonth = computed(() => {
    const max = Math.max(...props.statusChangeProgress.map(p => p.total), 0);
    // Round up to nearest multiple of 3 (minimum 3)
    return Math.max(Math.ceil(max / 3) * 3, 3);
});

const getStatusChangeBarHeight = (total) => {
    return Math.round((total / maxStatusChangesInMonth.value) * 100);
};

const formatDate = (dateString) => {
    if (!dateString) return '';
    const date = new Date(dateString);
    return date.toLocaleDateString('en-US', {
        month: 'short',
        day: 'numeric',
        year: 'numeric'
    });
};
</script>

<style>
.chart-bar-container {
    transition: all 0.15s ease-in-out;
}
.chart-bar-container:hover {
    background-color: rgba(255, 255, 255, 0.03);
}
.chart-bar-container:hover .chart-tooltip {
    display: block !important;
}

.recent-logs-table-wrapper {
    overflow-x: auto !important;
    -webkit-overflow-scrolling: touch;
    width: 100%;
    max-width: 100%;
    border-radius: var(--radius-sm, 8px);
    padding-bottom: 8px;
}

/* Custom Visible Scrollbar for Table */
.recent-logs-table-wrapper::-webkit-scrollbar {
    height: 8px;
}

.recent-logs-table-wrapper::-webkit-scrollbar-track {
    background: rgba(15, 23, 42, 0.6);
    border-radius: 4px;
}

.recent-logs-table-wrapper::-webkit-scrollbar-thumb {
    background: #6366f1;
    border-radius: 4px;
}

.recent-logs-table-wrapper::-webkit-scrollbar-thumb:hover {
    background: #4f46e5;
}

.recent-logs-table {
    width: 100%;
    min-width: 780px !important;
    border-collapse: collapse;
    text-align: left;
}

.recent-logs-table th {
    padding: 14px 16px;
    border-bottom: 2px solid var(--border-color, rgba(255, 255, 255, 0.08));
    font-weight: 600;
    color: var(--text-secondary, #94a3b8);
    font-size: 0.85rem;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    white-space: nowrap !important;
}

.recent-logs-table td {
    padding: 14px 16px;
    border-bottom: 1px solid var(--border-color, rgba(255, 255, 255, 0.08));
    font-size: 0.92rem;
    white-space: nowrap !important;
}

.recent-logs-table tbody tr:hover {
    background-color: rgba(255, 255, 255, 0.02);
}

@media (max-width: 1024px) {
    .content-grid-2 {
        grid-template-columns: 1fr !important;
        gap: 20px;
    }
}
</style>
