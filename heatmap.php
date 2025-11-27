<?php 
require_once 'config.php';
redirectIfNotLogged();

$db = (new Database())->getConnection();

/* ================================
    1. GET TOTAL INCIDENTS
================================ */
$total_stmt = $db->query("SELECT COUNT(*) AS total FROM incidents");
$total_incidents = $total_stmt->fetch(PDO::FETCH_ASSOC)['total'];

/* ================================
    2. GET INCIDENTS RESOLVED
================================ */
$resolved_stmt = $db->query("SELECT COUNT(*) AS resolved FROM incidents WHERE status = 'resolved'");
$resolved_incidents = $resolved_stmt->fetch(PDO::FETCH_ASSOC)['resolved'];

/* ================================
    3. GET INCIDENT COUNT PER BARANGAY
================================ */
$barangay_stmt = $db->query("
    SELECT barangay, COUNT(*) AS incident_count 
    FROM incidents 
    GROUP BY barangay
");
$barangay_data = $barangay_stmt->fetchAll(PDO::FETCH_ASSOC);

/* Count high risk (incidentCount >= 16) */
$high_risk = 0;
foreach ($barangay_data as $b) {
    if ($b['incident_count'] >= 16) $high_risk++;
}

/* ================================
    4. AUTO-POSITION MARKERS
================================ */
$positions = [
    ["top" => "20%", "left" => "30%"],
    ["top" => "40%", "left" => "60%"],
    ["top" => "60%", "left" => "20%"],
    ["top" => "30%", "left" => "70%"],
    ["top" => "70%", "left" => "50%"],
    ["top" => "50%", "left" => "40%"]
];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Heatmap Visualization - Municipality Incident Reporting</title>
    <link rel="stylesheet" href="style.css">
</head>

<body class="dashboard-page">
<?php include 'header.php'; ?>

<div class="dashboard-container">

    <div class="heat-content" style="background-color: white;">

        <header class="page-heat">
            <h1>Heatmap Visualization</h1>
            <p class="page-subt">Analyze incident hotspots across barangays with interactive filters.</p>
        </header>

        <!-- ====================== STATS ====================== -->
        <div class="heatmap-stats">
            <div class="stat-card">
                <div class="stat-info">
                    <h3>Total Incidents</h3>
                    <div class="stat-number"><?= $total_incidents ?></div>
                    <div class="stat-subtext">Live data from reports</div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-info">
                    <h3>High-Risk Barangays</h3>
                    <div class="stat-number"><?= $high_risk ?></div>
                    <div class="stat-subtext">16+ incidents</div>
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-info">
                    <h3>Incidents Resolved</h3>
                    <div class="stat-number"><?= $resolved_incidents ?></div>
                    <div class="stat-subtext">
                        <?= $total_incidents > 0 ? round(($resolved_incidents/$total_incidents)*100) : 0 ?>% resolution rate
                    </div>
                </div>
            </div>
        </div>

        <!-- ====================== HEATMAP ====================== -->
        <div class="heatmap-section">
            <div class="heatmap-container">

                <!-- FILTER PANEL (unchanged design) -->
                <div class="filter-panel">
                    <h3>Filter Options</h3>

                    <div class="filter-group">
                        <label for="incidentTypeFilter">Incident Type</label>
                        <select id="incidentTypeFilter">
                            <option value="all">All Incidents</option>
                            <option value="road-hazard">Road Hazard</option>
                            <option value="public-safety">Public Safety</option>
                            <option value="infrastructure">Infrastructure</option>
                            <option value="environmental">Environmental</option>
                            <option value="emergency">Emergency</option>
                        </select>
                    </div>

                    <div class="filter-group">
                        <label>Date Range</label>
                        <div class="date-range">
                            <input type="date" id="startDate">
                            <input type="date" id="endDate">
                        </div>
                    </div>

                    <div class="filter-group">
                        <label>Incident Rate Legend</label>
                        <div class="legend">
                            <div class="legend-item"><span class="legend-color high"></span>High (16+)</div>
                            <div class="legend-item"><span class="legend-color moderate"></span>Moderate (6–15)</div>
                            <div class="legend-item"><span class="legend-color low"></span>Low (1–5)</div>
                        </div>
                    </div>

                    <div class="filter-group">
                        <input type="text" id="barangaySearch" placeholder="Search barangays...">
                    </div>

                    <button class="clear-filters-btn">Clear Filters</button>
                </div>

                <!-- ====================== MAP AREA ====================== -->
                <div class="map-area">
                    <h3>Incident Heatmap by Barangay</h3>
                    <div class="map-container">
                        <div class="map-placeholder">

                            <div class="map-background">

                                <?php 
                                $i = 0;
                                foreach ($barangay_data as $b):

                                    $count = $b['incident_count'];
                                    $barangay = htmlspecialchars($b['barangay']);

                                    // Risk Level Class
                                    if ($count >= 16) $risk = "high";
                                    else if ($count >= 6) $risk = "moderate";
                                    else $risk = "low";

                                    // Auto-position
                                    $pos = $positions[$i % count($positions)];
                                ?>
                                <div 
                                    class="barangay-marker <?= $risk ?>" 
                                    style="top: <?= $pos['top'] ?>; left: <?= $pos['left'] ?>;"
                                    data-barangay="<?= $barangay ?>" 
                                    data-incidents="<?= $count ?>"
                                    onclick="openModal('<?= $barangay ?>')"
                                >
                                    <span class="marker-label"><?= $barangay ?></span>
                                    <span class="incident-count"><?= $count ?></span>
                                </div>
                                <?php $i++; endforeach; ?>

                            </div>

                            <div class="map-overlay">
                                <p>Interactive Incident Map</p>
                                <small>Click a barangay marker to view details</small>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <!-- ====================== MODAL ====================== -->
        <div id="incidentModal" class="modal">
            <div class="modal-content" style="margin-left: 35%;">
                <span class="close" onclick="closeModal()">&times;</span>
                <h3 id="modalTitle">Barangay Incident Details</h3>

<div class="modal-sections">
    <div id="tab1" class="tab-section active" style="height: 90%;">
        <div id="incidentListContainer">Loading...</div>
    </div>
            </div>
        </div>
<br>
    </div>
</div>

<script>
function openModal(barangay) {
    document.getElementById('modalTitle').innerText = barangay + " – Incident List"; 

    fetch("heatmap_fetch.php?barangay=" + barangay)
        .then(res => res.text())
        .then(data => {
            document.getElementById('modalBody').innerHTML = data;
        });

    document.getElementById('incidentModal').style.display = "block";
}

function closeModal() {
    document.getElementById('incidentModal').style.display = "none";
}
</script>
    <script>
        window.addEventListener('scroll', function() {
            const footer = document.querySelector('.footer');
            const scrollPosition = window.scrollY + window.innerHeight;
            const documentHeight = document.body.scrollHeight;
            if (scrollPosition >= documentHeight - 100) {
                footer.classList.add('visible');
            } else {
                footer.classList.remove('visible');
            }
        });
    </script>

    <script>
        function openModal(barangay) {
    document.getElementById('modalTitle').innerText = barangay + " – Incident List";

    fetch("heatmap_fetch.php?barangay=" + barangay)
        .then(res => res.text())
        .then(data => {
            document.getElementById('modalBody').innerHTML = data;
        });

    document.getElementById('incidentModal').style.display = "block";
}

    </script>
    <script>
        function openModal(barangay) {
            document.getElementById('modalTitle').innerText = barangay + " – Incident List";

            fetch("heatmap_fetch.php?barangay=" + barangay)
                .then(res => res.text())
                .then(data => {
                    document.getElementById('incidentListContainer').innerHTML = data;
                });

            document.getElementById('incidentModal').style.display = "block";
        }
    </script>
    <script>
        function showTab(tabId, btn) {
    document.querySelectorAll('.tab-section').forEach(sec => sec.classList.remove('active'));
    document.getElementById(tabId).classList.add('active');

    document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
    btn.classList.add('active');
}

    </script>
</script>
</body>
    <script>
        window.addEventListener('scroll', function() {
            const footer = document.querySelector('.footer');
            const scrollPosition = window.scrollY + window.innerHeight;
            const documentHeight = document.body.scrollHeight;
            if (scrollPosition >= documentHeight - 100) {
                footer.classList.add('visible');
            } else {
                footer.classList.remove('visible');
            }
        });
    </script>
</html>