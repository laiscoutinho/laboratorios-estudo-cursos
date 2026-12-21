"""Teste de regressão: a versão corrigida precisa rejeitar a entrada maliciosa.

Rode: python3 -m unittest labs/sqli-login/test_login.py -v
"""
import importlib.util
import pathlib
import unittest

HERE = pathlib.Path(__file__).parent


def load(name):
    spec = importlib.util.spec_from_file_location(name, HERE / f"{name}.py")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


PAYLOAD = "' OR '1'='1"


class TestLogin(unittest.TestCase):
    def test_vulneravel_aceita_payload(self):
        m = load("app_vulnerable")
        self.assertTrue(m.login(m.init_db(), "admin", PAYLOAD))  # falha demonstrada

    def test_corrigido_rejeita_payload(self):
        m = load("app_fixed")
        self.assertFalse(m.login(m.init_db(), "admin", PAYLOAD))

    def test_corrigido_aceita_login_legitimo(self):
        m = load("app_fixed")
        self.assertTrue(m.login(m.init_db(), "admin", "senha-ficticia-123"))


if __name__ == "__main__":
    unittest.main()
