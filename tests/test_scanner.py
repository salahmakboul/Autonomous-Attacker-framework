from scanner.wifi_scanner import WifiScanner
from unittest.mock import patch

@patch('subprocess.Popen')
def test_scanner_runs(mock_popen):
    cfg = {"interface":"wlan0", "monitor_interface":"wlan0mon"}
    WifiScanner(cfg).run()
    assert mock_popen.called
