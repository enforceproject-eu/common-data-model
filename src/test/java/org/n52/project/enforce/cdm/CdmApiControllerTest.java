package org.n52.project.enforce.cdm;

import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.net.URL;
import java.nio.charset.Charset;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.LinkedHashMap;

import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.TestInstance;
import org.junit.jupiter.api.TestInstance.Lifecycle;
import org.n52.project.enforce.cdm.api.CdmApiController;
import org.n52.project.enforce.cdm.utils.CdmUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.ResultActions;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;

import com.jayway.jsonpath.DocumentContext;
import com.jayway.jsonpath.JsonPath;

@TestInstance(Lifecycle.PER_CLASS)
class CdmApiControllerTest extends RepositoryTest {

    private MockMvc mvc;

    private CdmApiController cdmApiController;

    private final String cdmDataEndpoint = "/cdm_data";

    @Autowired
    CommonDataModelRepository commonDataModelRepository;

    @Autowired
    CdmUtils cdmUtils;

    /**
     * <p>
     * setUp.
     * </p>
     */
    @BeforeAll
    void setUp() {
        cdmApiController = new CdmApiController(commonDataModelRepository, cdmUtils);
        mvc = MockMvcBuilders.standaloneSetup(cdmApiController).build();
    }

//    @Test
    void testGetCdmData() throws Exception {
        ResultActions resultActions = performGetRequest(cdmDataEndpoint);
        resultActions.andExpect(status().isOk());
        resultActions = performGetRequest(cdmDataEndpoint);
        resultActions.andExpect(status().isOk());
        String content = resultActions.andReturn().getResponse().getContentAsString();
        assertNotNull(content);
        DocumentContext json = JsonPath.parse(content);
        assertTrue(json instanceof LinkedHashMap<?, ?>);
        Object features = ((LinkedHashMap<?, ?>)json).get("features");
        assertTrue(features == null);
    }

    private ResultActions performPostRequest(String endpoint,
            String requestName) throws Exception {
        URL postFileUrl = getClass().getClassLoader().getResource("requests/" + requestName);
        String content = new String(Files.readAllBytes(Paths.get(postFileUrl.toURI())), Charset.forName("UTF-8"));
        ResultActions resultActions =
                mvc.perform(post(endpoint).content(content).contentType(MediaType.APPLICATION_JSON));
        return resultActions;
    }

    private ResultActions performGetRequest(String endpoint) throws Exception {
        ResultActions resultActions = mvc.perform(get(endpoint).contentType(MediaType.APPLICATION_JSON));
        return resultActions;
    }
}